#!/usr/bin/env bash
# Installs Java structure files (.nbt) on your Docker server so you can place them with /place template.
# They go into a small "structure_pack" datapack in the world - no restart needed.
#
# Usage (on the Docker host):
#   bash install_structures_java.sh house.nbt tower.nbt ...
#
# Bedrock .mcstructure files don't work on Java - download the Java .nbt version of the build instead.
# (.schem / .schematic files are for WorldEdit; this script copies those into WorldEdit's folder if it's installed.)
# Different container name:  C=othername bash install_structures_java.sh ...
set -euo pipefail
C="${C:-minecraft-mc-1}"
NS="custom"                                  # placed as  custom:<name>
[ $# -ge 1 ] || { echo "Usage: bash $0 file1.nbt [file2.nbt ...]"; exit 1; }
command -v python3 >/dev/null || { echo "python3 is required on this machine"; exit 1; }
docker inspect "$C" >/dev/null 2>&1 || { echo "Container '$C' not found"; exit 1; }

LEVEL=$(docker exec "$C" sh -c "grep '^level-name=' /data/server.properties | cut -d= -f2-" | tr -d '\r')
LEVEL="${LEVEL:-world}"
PACK="/data/$LEVEL/datapacks/structure_pack"
WE=$(docker exec "$C" sh -c 'for d in /data/plugins/WorldEdit /data/config/worldedit; do [ -d "$d" ] && echo "$d" && break; done; true' | tr -d '\r' || true)

WORK=$(mktemp -d); trap 'rm -rf "$WORK"' EXIT
# pack.mcmeta that works on 1.21 and newer (including the 1.21.9+ min/max format fields)
cat > "$WORK/pack.mcmeta" <<'JSON'
{"pack": {"description": "Imported structures",
          "pack_format": 48,
          "supported_formats": {"min_inclusive": 48, "max_inclusive": 1000},
          "min_format": 48, "max_format": 1000}}
JSON

NAMES=(); SCHEMS=()
docker exec "$C" mkdir -p "$PACK/data/$NS/structure"
docker cp "$WORK/pack.mcmeta" "$C:$PACK/pack.mcmeta"
for f in "$@"; do
  [ -f "$f" ] || { echo "File not found: $f"; exit 1; }
  base=$(basename "$f"); ext="${base##*.}"; ext=$(echo "$ext" | tr 'A-Z' 'a-z')
  name=$(echo "${base%.*}" | tr 'A-Z' 'a-z' | tr -c 'a-z0-9_\n' '_')   # safe name for the command
  case "$ext" in
    nbt)
      docker cp "$f" "$C:$PACK/data/$NS/structure/$name.nbt"
      NAMES+=("$name"); cp "$f" "$WORK/$name.nbt" ;;
    schem|schematic)
      if [ -n "$WE" ]; then
        docker exec "$C" mkdir -p "$WE/schematics"
        docker cp "$f" "$C:$WE/schematics/$name.$ext"; SCHEMS+=("$name")
      else
        echo "SKIPPED $base: .$ext files need the WorldEdit plugin/mod, which isn't installed"
      fi ;;
    mcstructure)
      echo "SKIPPED $base: that's a Bedrock structure - it won't load on Java. Get the .nbt version." ;;
    *)
      echo "SKIPPED $base: not a .nbt, .schem or .schematic file" ;;
  esac
done

[ ${#NAMES[@]} -gt 0 ] || [ ${#SCHEMS[@]} -gt 0 ] || { echo "Nothing installed."; exit 1; }

if [ ${#NAMES[@]} -gt 0 ]; then
  docker exec "$C" rcon-cli reload >/dev/null
  echo
  echo "Installed into world: $LEVEL"
  for n in "${NAMES[@]}"; do
    python3 - "$WORK/$n.nbt" "$n" <<'PY'
import gzip, struct, sys
raw = open(sys.argv[1], "rb").read()
try: d = gzip.decompress(raw)
except OSError: d = raw
i = 0
def rd(fmt):
    global i; v = struct.unpack_from(">" + fmt, d, i); i += struct.calcsize(fmt); return v[0]
def name():
    n = rd("H"); global i; s = d[i:i+n].decode("utf8", "replace"); i += n; return s
size = None
def payload(t, key, depth):
    global i, size
    if t == 1: i += 1
    elif t == 2: i += 2
    elif t in (3, 5): i += 4
    elif t in (4, 6): i += 8
    elif t == 7: i += rd("i")
    elif t == 8: name()
    elif t == 9:
        et = rd("B"); n = rd("i")
        if key == "size" and depth == 1 and et == 3:
            size = [rd("i") for _ in range(n)]; return
        for _ in range(n): payload(et, None, depth + 1)
    elif t == 10:
        while True:
            ct = rd("B")
            if ct == 0: break
            k = name(); payload(ct, k, depth + 1)
    elif t == 11: i += 4 * rd("i")
    elif t == 12: i += 8 * rd("i")
try:
    rd("B"); name(); payload(10, None, 0)
except Exception: pass
s = "%d x %d x %d (X x Y x Z)" % tuple(size) if size else "unknown size"
print("  %-24s %s" % (sys.argv[2], s))
PY
  done
  echo
  echo "To place a structure (its corner goes at X Y Z):"
  echo "  In game:      /place template $NS:${NAMES[0]} ~ ~ ~"
  echo "  From Docker:  docker exec $C rcon-cli place template $NS:${NAMES[0]} X Y Z"
fi
if [ ${#SCHEMS[@]} -gt 0 ]; then
  echo
  echo "WorldEdit schematics copied: ${SCHEMS[*]}"
  echo "  In game:  //schem load ${SCHEMS[0]}   then   //paste"
fi
