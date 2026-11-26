#!/usr/bin/env bash
# Keeps any area loaded for a number of hours (farms, breeders, ...) while you're elsewhere, then unloads it.
# Needs PAUSE_WHEN_EMPTY_SECONDS: "0" in the compose file if nobody will be online.
#
# Run on the Docker host:
#   bash load_area_java.sh NAME X1 Z1 X2 Z2 HOURS     e.g.  bash load_area_java.sh breeder 715 156 720 183 4
#   bash load_area_java.sh NAME stop                  unload it now
#   bash load_area_java.sh list                       show what's running
# NAME is just a label so several areas can run at once. HOURS can be a decimal (0.5 = 30 minutes).
C="${C:-minecraft-mc-1}"
DIR="$HOME/.load_area"; mkdir -p "$DIR"
LOG="$HOME/load_area.log"
rc(){ docker exec "$C" rcon-cli "$*"; }

if [ "${1:-}" = "list" ]; then
  any=0
  for f in "$DIR"/*.pid; do
    [ -e "$f" ] || continue; n=$(basename "$f" .pid)
    if kill -0 "$(cat "$f")" 2>/dev/null; then echo "  $n: $(cat "$DIR/$n.area")  (until $(cat "$DIR/$n.until"))"; any=1
    else rm -f "$f"; fi
  done
  [ "$any" = 1 ] || echo "  nothing running"; exit 0
fi
NAME="${1:-}"; [ -n "$NAME" ] || { echo "Usage: bash $0 NAME X1 Z1 X2 Z2 HOURS | NAME stop | list"; exit 1; }
PIDF="$DIR/$NAME.pid"

if [ "${2:-}" = "stop" ]; then
  [ -f "$DIR/$NAME.area" ] || { echo "No area called '$NAME'"; exit 1; }
  [ -f "$PIDF" ] && kill "$(cat "$PIDF")" 2>/dev/null && echo "Timer stopped."
  rc "forceload remove $(cat "$DIR/$NAME.area")"; rm -f "$PIDF"; echo "$NAME unloaded."; exit 0
fi
if [ "${2:-}" = "_run" ]; then
  AREA="$3"; SECS="$4"
  echo "$(date '+%F %T') $NAME: loading $AREA for $SECS s"
  rc "forceload add $AREA"
  sleep "$SECS"
  rc "forceload remove $AREA"
  echo "$(date '+%F %T') $NAME: unloaded"; rm -f "$PIDF"; exit 0
fi

[ $# -eq 6 ] || { echo "Usage: bash $0 NAME X1 Z1 X2 Z2 HOURS | NAME stop | list"; exit 1; }
for n in "$2" "$3" "$4" "$5"; do [[ "$n" =~ ^-?[0-9]+$ ]] || { echo "Corners must be whole numbers"; exit 1; }; done
SECS=$(python3 -c "import sys; h=float(sys.argv[1]); assert h>0; print(int(h*3600))" "$6" 2>/dev/null) \
  || { echo "HOURS must be a number above 0"; exit 1; }
docker inspect "$C" >/dev/null 2>&1 || { echo "Container '$C' not found"; exit 1; }
[ -f "$PIDF" ] && kill -0 "$(cat "$PIDF")" 2>/dev/null && { echo "'$NAME' is already running - stop it first: bash $0 $NAME stop"; exit 1; }
AREA="$2 $3 $4 $5"
echo "$AREA" > "$DIR/$NAME.area"
date -d "+$SECS seconds" '+%a %H:%M' > "$DIR/$NAME.until" 2>/dev/null || echo "?" > "$DIR/$NAME.until"
nohup bash "$0" "$NAME" _run "$AREA" "$SECS" >> "$LOG" 2>&1 &
echo $! > "$PIDF"
echo "'$NAME' ($AREA) stays loaded for $6 hour(s), until $(cat "$DIR/$NAME.until"). Log: $LOG"
