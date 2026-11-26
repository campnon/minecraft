#!/usr/bin/env bash
# Backs up the Java server's world(s), mods, plugins, configs and settings to ~/minecraft-backups
# Usage (on the Docker host):   bash backup_server_java.sh
# Different container name:     C=othername bash backup_server_java.sh
# The server stays online: saving is paused while the files are copied, then turned back on.
set -euo pipefail
C="${C:-minecraft-mc-1}"
DEST="${DEST:-$HOME/minecraft-backups}"
KEEP="${KEEP:-10}"                       # how many backups to keep
STAMP=$(date +%Y-%m-%d_%H%M)
OUT="$DEST/java-backup-$STAMP.tar.gz"
docker inspect "$C" >/dev/null 2>&1 || { echo "Container '$C' not found"; exit 1; }
[ "$(docker inspect -f '{{.State.Running}}' "$C")" = "true" ] || { echo "Container '$C' is not running - start it first"; exit 1; }
mkdir -p "$DEST"
rc(){ docker exec "$C" rcon-cli "$@" || true; }

LEVEL=$(docker exec "$C" sh -c "grep '^level-name=' /data/server.properties | cut -d= -f2-" | tr -d '\r')
LEVEL="${LEVEL:-world}"

# Make sure saving gets turned back on even if something below fails
trap 'rc save-on >/dev/null; rc say "Backup finished" >/dev/null' EXIT

rc say "Server backup starting - you may notice a little lag"
rc save-off
rc save-all flush
sleep 5

echo "Copying files..."
# world, world_nether, world_the_end (Paper splits dimensions), plus mods/plugins/config and settings
docker exec "$C" sh -c '
  cd /data
  L="$1"; set --
  for p in "$L" "$L"_nether "$L"_the_end mods plugins config server.properties ops.json \
           whitelist.json banned-players.json banned-ips.json; do
    [ -e "$p" ] && set -- "$@" "$p"
  done
  printf "  %s\n" "$@" >&2
  tar -czf - "$@"
' sh "$LEVEL" > "$OUT"

echo "Backup saved: $OUT ($(du -h "$OUT" | cut -f1))"

# Remove old backups beyond KEEP
ls -1t "$DEST"/java-backup-*.tar.gz 2>/dev/null | tail -n +$((KEEP + 1)) | xargs -r rm -f
echo "Backups kept in $DEST:"; ls -1t "$DEST"/java-backup-*.tar.gz | sed 's/^/  /'
