#!/usr/bin/env bash
# Keeps a crop farm loaded for a set time so crops grow while you're away, then unloads it.
# (Java 1.21.5+: force-loaded chunks get random ticks, so crops grow with nobody nearby.)
# Also needs PAUSE_WHEN_EMPTY_SECONDS: "0" so the server doesn't pause when everyone logs off.
#
# Run on the Docker host:
#   bash grow_farm_java.sh               (default farm, 60 minutes)
#   bash grow_farm_java.sh 90            (default farm, 90 minutes)
#   bash grow_farm_java.sh stop          (unload it now)
#   X1=.. Z1=.. X2=.. Z2=.. NAME=other bash grow_farm_java.sh 60    (a different farm)
C="${C:-minecraft-mc-1}"
X1="${X1:-168}"; Z1="${Z1:--4}"; X2="${X2:-186}"; Z2="${Z2:--24}"
NAME="${NAME:-farm}"
LOG="$HOME/grow_farm.log"; PIDF="$HOME/.grow_farm_$NAME.pid"
rc(){ docker exec "$C" rcon-cli "$*"; }

if [ "${1:-}" = "stop" ]; then
  [ -f "$PIDF" ] && kill "$(cat "$PIDF")" 2>/dev/null && echo "Timer stopped."
  rc "forceload remove $X1 $Z1 $X2 $Z2"; rm -f "$PIDF"; exit 0
fi
if [ "${1:-}" = "_run" ]; then
  MIN="$2"
  echo "$(date '+%F %T') loading $NAME ($X1 $Z1 to $X2 $Z2) for $MIN min"
  rc "forceload add $X1 $Z1 $X2 $Z2"
  sleep "$((MIN * 60))"
  rc "forceload remove $X1 $Z1 $X2 $Z2"
  echo "$(date '+%F %T') $NAME unloaded"; rm -f "$PIDF"; exit 0
fi

MIN="${1:-60}"
[[ "$MIN" =~ ^[0-9]+$ ]] && [ "$MIN" -ge 1 ] || { echo "Usage: bash $0 [minutes] | stop"; exit 1; }
docker inspect "$C" >/dev/null 2>&1 || { echo "Container '$C' not found"; exit 1; }
[ -f "$PIDF" ] && kill -0 "$(cat "$PIDF")" 2>/dev/null && { echo "Already running - stop it first with: bash $0 stop"; exit 1; }
nohup bash "$0" _run "$MIN" >> "$LOG" 2>&1 &
echo $! > "$PIDF"
echo "Farm ($X1 $Z1 to $X2 $Z2) stays loaded for $MIN minutes, then unloads. Log: $LOG"
