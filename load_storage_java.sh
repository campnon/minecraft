#!/usr/bin/env bash
# Keeps the storage system loaded for a few hours so it can sort while you're away, then unloads it.
# Usage (on the Docker host):
#   bash load_storage_java.sh            (3 hours)
#   bash load_storage_java.sh 5          (5 hours)
# Runs in the background, so you can close the terminal. Stop early with:  bash load_storage_java.sh stop
# Different storage spot: change the corners below (X from the origin to origin+88, Z to origin+64).
C="${C:-minecraft-mc-1}"
X1=870; Z1=-1432; X2=958; Z2=-1368
LOG="$HOME/load_storage.log"
PIDF="$HOME/.load_storage.pid"
rc(){ docker exec "$C" rcon-cli "$*"; }

if [ "${1:-}" = "stop" ]; then
  [ -f "$PIDF" ] && kill "$(cat "$PIDF")" 2>/dev/null && echo "Timer stopped."
  rc "forceload remove $X1 $Z1 $X2 $Z2"; rm -f "$PIDF"; exit 0
fi
if [ "${1:-}" = "_run" ]; then
  HOURS="$2"
  echo "$(date '+%F %T') loading storage for $HOURS hour(s)"
  rc "forceload add $X1 $Z1 $X2 $Z2"
  sleep "$((HOURS * 3600))"
  rc "forceload remove $X1 $Z1 $X2 $Z2"
  echo "$(date '+%F %T') storage unloaded"; rm -f "$PIDF"; exit 0
fi

HOURS="${1:-3}"
[[ "$HOURS" =~ ^[0-9]+$ ]] && [ "$HOURS" -ge 1 ] || { echo "Usage: bash $0 [hours] | stop"; exit 1; }
docker inspect "$C" >/dev/null 2>&1 || { echo "Container '$C' not found"; exit 1; }
[ -f "$PIDF" ] && kill -0 "$(cat "$PIDF")" 2>/dev/null && { echo "Already running - stop it first with: bash $0 stop"; exit 1; }
nohup bash "$0" _run "$HOURS" >> "$LOG" 2>&1 &
echo $! > "$PIDF"
echo "Storage will stay loaded for $HOURS hour(s), then unload. Log: $LOG"
