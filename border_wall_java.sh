#!/usr/bin/env bash
# Builds a 1-block-thick stone wall one block OUTSIDE a rectangular area, from TOP down to just above
# the bedrock floor (Y -63). Keeps lava and water from flowing into the hole you're digging.
# Usage (on the Docker host):
#   bash border_wall_java.sh X1 Z1 X2 Z2 TOP
#   e.g. bash border_wall_java.sh 57 33 96 43 -14
set -euo pipefail
C="${C:-minecraft-mc-1}"
[ $# -eq 5 ] || { echo "Usage: bash $0 X1 Z1 X2 Z2 TOP"; exit 1; }
X1=$(( $1 < $3 ? $1 : $3 )); X2=$(( $1 > $3 ? $1 : $3 ))
Z1=$(( $2 < $4 ? $2 : $4 )); Z2=$(( $2 > $4 ? $2 : $4 ))
TOP=$5; BOTTOM=-63
WX1=$((X1 - 1)); WX2=$((X2 + 1)); WZ1=$((Z1 - 1)); WZ2=$((Z2 + 1))
FAILS=0
# Sends one command over RCON and prints it only if Minecraft reports a problem
cmd(){
  local out; out=$(docker exec "$C" rcon-cli "$*" 2>&1) || true
  if printf '%s' "$out" | grep -qiE 'unknown|incorrect|expected|invalid|not a container|not loaded|outside|too many|can.t|cannot|error|fail|not found|<--'; then
    echo "  ! $* -> $out"; FAILS=$((FAILS + 1))
  fi
}
echo "Wall around X $X1..$X2, Z $Z1..$Z2 at X $WX1/$WX2 and Z $WZ1/$WZ2, Y $BOTTOM to $TOP"
cmd forceload add $WX1 $WZ1 $WX2 $WZ2
sleep 5
# Each side is split into chunks of 16 layers so it never hits the 32,768-block limit
for y in $(seq $BOTTOM 16 $TOP); do
  t=$((y + 15)); [ $t -gt $TOP ] && t=$TOP
  cmd fill $WX1 $y $WZ1 $WX2 $t $WZ1 stone   # north side
  cmd fill $WX1 $y $WZ2 $WX2 $t $WZ2 stone   # south side
  cmd fill $WX1 $y $WZ1 $WX1 $t $WZ2 stone   # west side
  cmd fill $WX2 $y $WZ1 $WX2 $t $WZ2 stone   # east side
done
cmd forceload remove $WX1 $WZ1 $WX2 $WZ2
cmd say Stone border wall built
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
