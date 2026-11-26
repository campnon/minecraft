#!/usr/bin/env bash
# Removes an installed datapack, mod or plugin from the Java Docker server.
# Usage (on the Docker host):   bash remove_java_pack.sh capitator
# The word is matched against file names in the world's datapacks folder, /data/mods and /data/plugins
# (case-insensitive). You'll see the list and confirm before anything is deleted.
set -euo pipefail
C="${C:-minecraft-mc-1}"
[ $# -eq 1 ] || { echo "Usage: bash $0 <part of pack name>"; exit 1; }
WORD="$1"
docker inspect "$C" >/dev/null 2>&1 || { echo "Container '$C' not found"; exit 1; }
LEVEL=$(docker exec "$C" sh -c "grep '^level-name=' /data/server.properties | cut -d= -f2-" | tr -d '\r')
LEVEL="${LEVEL:-world}"

matches=$(docker exec "$C" sh -c "ls -d '/data/$LEVEL/datapacks/'* /data/mods/*.jar /data/plugins/*.jar 2>/dev/null" \
          | tr -d '\r' | grep -i -- "$WORD" || true)
[ -n "$matches" ] || { echo "Nothing installed matched '$WORD'"; exit 1; }
echo "These will be removed:"; echo "$matches" | sed 's/^/  /'
read -r -p "Continue? [y/N] " a; [[ "$a" =~ ^[Yy]$ ]] || { echo "Cancelled."; exit 0; }

NEED_RESTART=0; NEED_RELOAD=0
while IFS= read -r p; do
  case "$p" in
    */datapacks/*)
      docker exec "$C" rcon-cli datapack disable "\"file/$(basename "$p")\"" >/dev/null 2>&1 || true
      NEED_RELOAD=1 ;;
    *) NEED_RESTART=1 ;;
  esac
  docker exec "$C" rm -rf "$p"
  echo "Removed: $p"
  case "$p" in /data/plugins/*)
    echo "  (its settings folder in /data/plugins was left in place - delete it too if you won't reinstall)";;
  esac
done <<< "$matches"

if [ "$NEED_RESTART" = 1 ]; then
  read -r -p "Restart the server now? [y/N] " a
  if [[ "$a" =~ ^[Yy]$ ]]; then docker restart "$C" >/dev/null && echo "Restarted."; else echo "Restart later with: docker restart $C"; fi
elif [ "$NEED_RELOAD" = 1 ]; then
  docker exec "$C" rcon-cli reload
  echo "Datapacks reloaded."
fi
