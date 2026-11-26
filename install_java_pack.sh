#!/usr/bin/env bash
# Installs Java Edition add-ons on your Docker server. It figures out what each file is:
#   datapack (.zip with pack.mcmeta + data/)  -> /data/<world>/datapacks   (loads with /reload, no restart)
#   Fabric/Forge/NeoForge mod (.jar)          -> /data/mods                 (needs a restart)
#   Paper/Spigot plugin (.jar)                -> /data/plugins              (needs a restart)
# It also checks the file matches your server type, and stops if you give it a Bedrock .mcaddon/.mcpack.
#
# Usage (on the Docker host):   bash install_java_pack.sh "Tree Capitator.zip" [more files ...]
# Different container name:     C=othername bash install_java_pack.sh file.zip
set -euo pipefail
C="${C:-minecraft-mc-1}"
[ $# -ge 1 ] || { echo "Usage: bash $0 file.zip|file.jar [more files ...]"; exit 1; }
for f in "$@"; do [ -f "$f" ] || { echo "File not found: $f"; exit 1; }; done
command -v python3 >/dev/null || { echo "python3 is required on this machine"; exit 1; }
docker inspect "$C" >/dev/null 2>&1 || { echo "Container '$C' not found"; exit 1; }

# Server type from the container's TYPE setting (itzg/minecraft-server; default is VANILLA)
TYPE=$(docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' "$C" | sed -n 's/^TYPE=//p' | tr 'a-z' 'A-Z')
TYPE="${TYPE:-VANILLA}"
LEVEL=$(docker exec "$C" sh -c "grep '^level-name=' /data/server.properties | cut -d= -f2-" | tr -d '\r')
LEVEL="${LEVEL:-world}"
echo "Server type: $TYPE    World: $LEVEL"

WORK=$(mktemp -d); trap 'rm -rf "$WORK"' EXIT
START=$(date -u +%Y-%m-%dT%H:%M:%SZ)

# 1. Work out what each file is and get it ready to copy
python3 - "$WORK" "$TYPE" "$@" <<'PY'
import sys, os, re, json, zipfile, shutil
work, stype, files = sys.argv[1], sys.argv[2], sys.argv[3:]
LOADERS = {
    "fabric":   ({"FABRIC", "QUILT"}, "a Fabric mod"),
    "quilt":    ({"QUILT"}, "a Quilt mod"),
    "forge":    ({"FORGE"}, "a Forge mod"),
    "neoforge": ({"NEOFORGE"}, "a NeoForge mod"),
    "plugin":   ({"PAPER", "SPIGOT", "BUKKIT", "PURPUR", "FOLIA", "PUFFERFISH", "MOHIST", "MAGMA", "ARCLIGHT"},
                 "a Paper/Spigot plugin"),
}
plan, errors = [], []

def safe(name):
    return re.sub(r"[^A-Za-z0-9._+-]+", "_", name)

def jar_kind(z, names):
    low = {n.lower(): n for n in names}
    if "fabric.mod.json" in low: return "fabric"
    if "quilt.mod.json" in low: return "quilt"
    if "meta-inf/neoforge.mods.toml" in low: return "neoforge"
    if "meta-inf/mods.toml" in low or "mcmod.info" in low: return "forge"
    if "plugin.yml" in low or "paper-plugin.yml" in low: return "plugin"
    return None

for i, f in enumerate(files):
    base = os.path.basename(f)
    if base.lower().endswith((".mcaddon", ".mcpack", ".mcstructure", ".mcworld")):
        errors.append("%s is a Bedrock file - it won't work on a Java server. Download the Java version "
                      "(a datapack .zip, or a mod/plugin .jar) instead." % base); continue
    if not zipfile.is_zipfile(f):
        errors.append("%s is not a .zip or .jar file." % base); continue
    with zipfile.ZipFile(f) as z:
        names = [n.replace("\\", "/") for n in z.namelist()]
        # Mods and plugins
        k = jar_kind(z, names)
        if k:
            ok, desc = LOADERS[k]
            if stype not in ok:
                errors.append("%s is %s, but this server is TYPE=%s. Get the version made for your server "
                              "type (or change TYPE in your compose file)." % (base, desc, stype)); continue
            dest = "plugins" if k == "plugin" else "mods"
            name = base if base.lower().endswith(".jar") else os.path.splitext(base)[0] + ".jar"
            plan.append({"kind": dest, "src": os.path.abspath(f), "name": safe(name), "label": desc}); continue
        # Bedrock pack renamed to .zip?
        if any(n.lower().endswith("manifest.json") for n in names) and not any(n.endswith("pack.mcmeta") for n in names):
            errors.append("%s is a Bedrock pack (it has manifest.json) - it won't work on Java." % base); continue
        # Datapacks / resource packs: find every folder that holds a pack.mcmeta
        roots = sorted({n[:-len("pack.mcmeta")] for n in names if n == "pack.mcmeta" or n.endswith("/pack.mcmeta")})
        if not roots:
            jars = [n for n in names if n.lower().endswith(".jar")]
            msg = "%s has no pack.mcmeta, fabric.mod.json or plugin.yml, so it isn't a datapack, mod or plugin." % base
            if jars: msg += " It contains .jar files - unzip it and install those instead: " + ", ".join(jars[:5])
            errors.append(msg); continue
        found = False
        for r in roots:
            has_data = any(n.startswith(r + "data/") for n in names)
            has_assets = any(n.startswith(r + "assets/") for n in names)
            if not has_data:
                if has_assets:
                    print("NOTE: %s%s is a resource pack (textures/sounds). Servers can't install those - players add it "
                          "in their own client, or you host the zip and set RESOURCE_PACK in your compose file."
                          % (base, (" (" + r.rstrip("/") + ")") if r else ""))
                continue
            found = True
            if r == "":
                name = base if base.lower().endswith(".zip") else base + ".zip"
                plan.append({"kind": "datapack", "src": os.path.abspath(f), "name": safe(name), "label": "a datapack"})
            else:  # pack sits inside a folder in the zip - repack it so the server can read it
                name = safe(r.rstrip("/").split("/")[-1]) + ".zip"
                out = os.path.join(work, "repack_%d_%s" % (i, name))
                with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as o:
                    for info in z.infolist():
                        n = info.filename.replace("\\", "/")
                        if n.startswith(r) and not n.endswith("/") and ".." not in n.split("/"):
                            o.writestr(n[len(r):], z.read(info))
                plan.append({"kind": "datapack", "src": out, "name": name, "label": "a datapack"})

for p in plan: print("Found %s: %s" % (p["label"], p["name"]))
for e in errors: print("SKIPPED: " + e)
json.dump(plan, open(os.path.join(work, "plan.json"), "w"))
PY

python3 -c "import json,sys;sys.exit(0 if json.load(open('$WORK/plan.json')) else 1)" || { echo "Nothing to install."; exit 1; }

# 2. Copy everything into the server
NEED_RESTART=0; NEED_RELOAD=0; DPS=()
while IFS=$'\t' read -r kind src name; do
  case "$kind" in
    datapack) dir="/data/$LEVEL/datapacks"; NEED_RELOAD=1; DPS+=("$name") ;;
    mods)     dir="/data/mods";    NEED_RESTART=1 ;;
    plugins)  dir="/data/plugins"; NEED_RESTART=1 ;;
  esac
  docker exec "$C" mkdir -p "$dir"
  docker cp "$src" "$C:$dir/$name"
  echo "  installed: $dir/$name"
done < <(python3 -c "import json;[print(p['kind']+'\t'+p['src']+'\t'+p['name']) for p in json.load(open('$WORK/plan.json'))]")

# 3. Load it
echo
if [ "$NEED_RELOAD" = 1 ] && [ "$NEED_RESTART" = 0 ]; then
  docker exec "$C" rcon-cli reload >/dev/null || true
  sleep 3
  # A datapack made for a different Minecraft version fails to load - and would stop the server
  # from starting next time. If that happened, take it straight back out.
  ERR=$(docker logs --since "$START" "$C" 2>&1 | grep -iE 'failed to (reload|parse|load)|registry loading errors|caused by|exception' || true)
  if [ -n "$ERR" ]; then
    echo "PROBLEM: the server could not load the new datapack(s) - most likely made for a different Minecraft version."
    echo "Server said:"; echo "$ERR" | head -10 | sed 's/^/  /'
    for name in "${DPS[@]}"; do
      docker exec "$C" rcon-cli datapack disable "\"file/$name\"" >/dev/null 2>&1 || true
      docker exec "$C" rm -f "/data/$LEVEL/datapacks/$name"
      echo "Removed again: $name  (look for a version made for your Minecraft version)"
    done
    docker exec "$C" rcon-cli reload >/dev/null || true
    exit 1
  fi
  echo "Datapacks reloaded. Enabled datapacks:"
  docker exec "$C" rcon-cli datapack list enabled
else
  read -r -p "Restart the server now so it loads? [y/N] " a
  if [[ "$a" =~ ^[Yy]$ ]]; then docker restart "$C" >/dev/null && echo "Restarted."; else echo "Restart later with: docker restart $C"; fi
fi
