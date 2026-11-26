#!/usr/bin/env bash
# Clears the test platform and any house pieces: X -160..-40, Y 150..180, Z -370..-240 (deleted, no drops)
# Run on the Docker host:  bash clear_platform_area_java.sh
C="${C:-minecraft-mc-1}"
X1=-160; X2=-40; Z1=-370; Z2=-240; Y1=150; Y2=180
FAILS=0
# Sends one command over RCON and prints it only if Minecraft reports a problem
cmd(){
  local out; out=$(docker exec "$C" rcon-cli "$*" 2>&1) || true
  if printf '%s' "$out" | grep -qiE 'unknown|incorrect|expected|invalid|not a container|not loaded|outside|too many|can.t|cannot|error|fail|not found|<--'; then
    echo "  ! $* -> $out"; FAILS=$((FAILS + 1))
  fi
}
cmd forceload add $X1 $Z1 $X2 $Z2
echo "Waiting for the area to load..."
sleep 10
# 121 x 131 blocks per layer, so 2 layers per fill stays under the 32,768-block limit
for y in $(seq $Y1 2 $Y2); do
  top=$((y + 1)); [ $top -gt $Y2 ] && top=$Y2
  cmd fill $X1 $y $Z1 $X2 $top $Z2 air
done
sleep 1
cmd forceload remove $X1 $Z1 $X2 $Z2
cmd say Platform area cleared
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
