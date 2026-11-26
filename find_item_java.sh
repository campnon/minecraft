#!/usr/bin/env bash
# Finds an item in a part of the world: copies those chunks off the server (no shutdown) and searches every
# chest, barrel, hopper, dropper, crafter, furnace, shulker box (also boxes inside chests), minecart,
# item frame, copper golem's hands and dropped item for it.
#
# Run on the Docker host:
#   bash find_item_java.sh flint                       (searches the storage system area)
#   bash find_item_java.sh iron_block 1483 -584 1535 -530   (any area: X1 Z1 X2 Z2)
#   bash find_item_java.sh flint again                 (search the last copy again, no new copy)
#
# The copied chunks are kept in ~/minecraft-item-search/<date> so you can search them again.
set -euo pipefail
C="${C:-minecraft-mc-1}"
[ $# -ge 1 ] || { echo "Usage: bash $0 ITEM [X1 Z1 X2 Z2 | again]"; exit 1; }
ITEM="$1"; shift
X1=870; Z1=-1432; X2=958; Z2=-1368          # storage system
AGAIN=0
if [ "${1:-}" = "again" ]; then AGAIN=1
elif [ $# -eq 4 ]; then X1=$1; Z1=$2; X2=$3; Z2=$4
elif [ $# -ne 0 ]; then echo "Usage: bash $0 ITEM [X1 Z1 X2 Z2 | again]"; exit 1; fi
command -v python3 >/dev/null || { echo "python3 is required on this machine"; exit 1; }
BASE="$HOME/minecraft-item-search"
AREA="$BASE/area.txt"

if [ "$AGAIN" = 1 ]; then
  SNAP=$(ls -1dt "$BASE"/20* 2>/dev/null | head -n1)
  [ -n "$SNAP" ] || { echo "No earlier copy found - run without 'again' first."; exit 1; }
  read -r X1 Z1 X2 Z2 < "$SNAP/area.txt"
else
  docker inspect "$C" >/dev/null 2>&1 || { echo "Container '$C' not found"; exit 1; }
  LEVEL=$(docker exec "$C" sh -c "grep '^level-name=' /data/server.properties | cut -d= -f2-" | tr -d '\r')
  LEVEL="${LEVEL:-world}"
  SNAP="$BASE/$(date +%Y-%m-%d_%H%M%S)"; mkdir -p "$SNAP"
  echo "$X1 $Z1 $X2 $Z2" > "$SNAP/area.txt"
  # overworld region/entities folders (skip nether and end)
  DIRS=$(docker exec "$C" sh -c "find '/data/$LEVEL' -type d \( -name region -o -name entities \)" | tr -d '\r' \
         | grep -viE 'DIM-1|DIM1|the_nether|the_end|poi' || true)
  [ -n "$DIRS" ] || { echo "Couldn't find the world's region folders"; exit 1; }
  # which region files cover the area (a region file is 512 x 512 blocks)
  FILES=$(python3 -c "
import sys
x1,z1,x2,z2=map(int,sys.argv[1:])
for rx in range(min(x1,x2)>>9, (max(x1,x2)>>9)+1):
  for rz in range(min(z1,z2)>>9, (max(z1,z2)>>9)+1): print('r.%d.%d.mca'%(rx,rz))" "$X1" "$Z1" "$X2" "$Z2")
  echo "Saving the world and copying the chunks (server stays online)..."
  docker exec "$C" rcon-cli save-off >/dev/null || true
  docker exec "$C" rcon-cli save-all flush >/dev/null || true
  sleep 3
  while IFS= read -r d; do
    kind=$(basename "$d"); mkdir -p "$SNAP/$kind"
    for f in $FILES; do
      docker cp "$C:$d/$f" "$SNAP/$kind/$f" >/dev/null 2>&1 && echo "  copied $kind/$f" || true
    done
  done <<< "$DIRS"
  docker exec "$C" rcon-cli save-on >/dev/null || true
  # keep the last 5 copies
  ls -1dt "$BASE"/20* 2>/dev/null | tail -n +6 | xargs -r rm -rf
fi

echo "Searching for '$ITEM' in X $X1..$X2, Z $Z1..$Z2 ..."
python3 -I - "$SNAP" "$ITEM" "$X1" "$Z1" "$X2" "$Z2" <<'PY'
import sys, os, struct, zlib, gzip
snap, want, x1, z1, x2, z2 = sys.argv[1], sys.argv[2].lower(), *map(int, sys.argv[3:])
if ":" not in want: want = "minecraft:" + want
xa, xb, za, zb = min(x1,x2), max(x1,x2), min(z1,z2), max(z1,z2)

def nbt(d):
    i = 0
    def rd(f):
        nonlocal i; v = struct.unpack_from(">" + f, d, i); i += struct.calcsize(f); return v[0]
    def st():
        nonlocal i; n = rd("H"); s = d[i:i+n].decode("utf8", "replace"); i += n; return s
    def p(t):
        nonlocal i
        if t == 1: return rd("b")
        if t == 2: return rd("h")
        if t == 3: return rd("i")
        if t == 4: return rd("q")
        if t == 5: return rd("f")
        if t == 6: return rd("d")
        if t == 7: n = rd("i"); i += n; return None
        if t == 8: return st()
        if t == 9: et = rd("B"); n = rd("i"); return [p(et) for _ in range(n)]
        if t == 10:
            o = {}
            while True:
                ct = rd("B")
                if ct == 0: return o
                k = st(); o[k] = p(ct)
        if t == 11: n = rd("i"); i += 4 * n; return None
        if t == 12: n = rd("i"); i += 8 * n; return None
        raise ValueError("bad tag %d" % t)
    t = rd("B"); st(); return p(t)

def chunks(path):
    data = open(path, "rb").read()
    for k in range(1024):
        off, = struct.unpack_from(">I", data, k * 4)
        sec, cnt = off >> 8, off & 0xFF
        if sec == 0: continue
        ln, comp = struct.unpack_from(">IB", data, sec * 4096)
        raw = data[sec * 4096 + 5: sec * 4096 + 4 + ln]
        if comp & 128:
            print("  (skipped an oversized chunk stored in a separate .mcc file)"); continue
        try:
            if comp == 1: raw = gzip.decompress(raw)
            elif comp == 2: raw = zlib.decompress(raw)
            elif comp == 3: pass
            else: print("  (skipped a chunk with compression type %d)" % comp); continue
            yield nbt(raw)
        except Exception as e:
            print("  (couldn't read one chunk: %s)" % e)

def stacks(o, path=""):
    """yield (count, where-inside) for every item stack matching `want` anywhere in o"""
    if isinstance(o, dict):
        if o.get("id") == want and ("count" in o or "Count" in o):
            yield (o.get("count", o.get("Count", 1)), path)
        for k, v in o.items():
            sub = path
            if k == "Slot": continue
            if k in ("minecraft:container", "minecraft:bundle_contents"): sub = "inside a shulker box/bundle"
            yield from stacks(v, sub)
    elif isinstance(o, list):
        for v in o: yield from stacks(v, path)

near = {}
def note_near(o):
    if isinstance(o, dict):
        i = o.get("id")
        if isinstance(i, str) and ("count" in o or "Count" in o) and want.split(":")[1] in i and i != want:
            near[i] = near.get(i, 0) + 1
        for v in o.values(): note_near(v)
    elif isinstance(o, list):
        for v in o: note_near(v)

found = []
for kind in ("region", "entities"):
    folder = os.path.join(snap, kind)
    if not os.path.isdir(folder): continue
    for f in sorted(os.listdir(folder)):
        for ch in chunks(os.path.join(folder, f)):
            if kind == "region":
                for be in ch.get("block_entities", []) or []:
                    x, y, z = be.get("x"), be.get("y"), be.get("z")
                    if x is None or not (xa <= x <= xb and za <= z <= zb): continue
                    note_near(be)
                    for cnt, inside in stacks(be):
                        found.append((x, y, z, be.get("id", "?").split(":")[-1], cnt, inside))
            else:
                for e in ch.get("Entities", []) or []:
                    pos = e.get("Pos") or [0, 0, 0]
                    x, y, z = (int(v // 1) for v in pos)
                    if not (xa <= x <= xb and za <= z <= zb): continue
                    note_near(e)
                    for cnt, inside in stacks(e):
                        what = e.get("id", "?").split(":")[-1]
                        if what == "item": what = "dropped item (on the ground)"
                        found.append((x, y, z, what, cnt, inside))

if not found:
    print("\nNo '%s' found in that area." % want)
    if near: print("Similar items that ARE there: " + ", ".join("%s (%d)" % kv for kv in sorted(near.items())))
    print("Tip: use the exact item id, e.g. flint, iron_block, pale_oak_planks.")
else:
    total = sum(f[4] for f in found)
    print("\nFound %d %s in %d place(s):\n" % (total, want, len(found)))
    print("  %-22s %-28s %s" % ("X Y Z", "in", "count"))
    found.sort(key=lambda f: (f[3], f[1], f[0], f[2]))
    for x, y, z, what, cnt, inside in found:
        print("  %-22s %-28s %d%s" % ("%d %d %d" % (x, y, z), what, cnt, ("  (" + inside + ")") if inside else ""))
    print("\nTeleport to the first one:  docker exec minecraft-mc-1 rcon-cli \"tp campnonet %d %d %d\"" % (found[0][0], found[0][1] + 1, found[0][2]))
print("\nThis is a snapshot from when the chunks were copied - items in hoppers may have moved since.")
PY
