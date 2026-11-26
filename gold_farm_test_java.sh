#!/usr/bin/env bash
# Places or removes the gold_farm structure (75 x 102 x 73) with its corner at 449 64 1162.
# It covers X 449-523, Y 64-165, Z 1162-1234.
# 'place' needs the Java version of the build installed first:  bash install_structures_java.sh gold_farm.nbt
# Run on the Docker host:
#   bash gold_farm_test_java.sh place
#   bash gold_farm_test_java.sh remove
set -euo pipefail
C="${C:-minecraft-mc-1}"
X1=449; Y1=64; Z1=1162
X2=523; Y2=165; Z2=1234
FAILS=0
# Sends one command over RCON and prints it only if Minecraft reports a problem
cmd(){
  local out; out=$(docker exec "$C" rcon-cli "$*" 2>&1) || true
  if printf '%s' "$out" | grep -qiE 'unknown|incorrect|expected|invalid|not a container|not loaded|outside|too many|can.t|cannot|error|fail|not found|<--'; then
    echo "  ! $* -> $out"; FAILS=$((FAILS + 1))
  fi
}
case "${1:-}" in
  place)
    cmd forceload add $X1 $Z1 $X2 $Z2
    echo "Waiting for the area to load..."; sleep 10
    cmd place template custom:gold_farm $X1 $Y1 $Z1
    sleep 2
    cmd forceload remove $X1 $Z1 $X2 $Z2
    cmd say Gold farm placed at $X1 $Y1 $Z1
    ;;
  remove)
    cmd forceload add $X1 $Z1 $X2 $Z2
    echo "Waiting for the area to load..."; sleep 10
    # 75 x 73 = 5,475 blocks per layer, so 5 layers per fill stays under 32,768
    for y in $(seq $Y1 5 $Y2); do
      top=$((y + 4)); [ $top -gt $Y2 ] && top=$Y2
      cmd fill $X1 $y $Z1 $X2 $top $Z2 air
    done
    cmd forceload remove $X1 $Z1 $X2 $Z2
    cmd say Gold farm removed
    ;;
  *) echo "Usage: bash $0 place|remove"; exit 1;;
esac
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
