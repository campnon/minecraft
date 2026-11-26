#!/usr/bin/env bash
# Removes every block from X 449-495, Z 1162-1175, from Y 64 up to the build limit (319). No drops.
# Run on the Docker host:  bash clear_to_sky_java.sh
C="${C:-minecraft-mc-1}"
FAILS=0
# Sends one command over RCON and prints it only if Minecraft reports a problem
cmd(){
  local out; out=$(docker exec "$C" rcon-cli "$*" 2>&1) || true
  if printf '%s' "$out" | grep -qiE 'unknown|incorrect|expected|invalid|not a container|not loaded|outside|too many|can.t|cannot|error|fail|not found|<--'; then
    echo "  ! $* -> $out"; FAILS=$((FAILS + 1))
  fi
}
# 47 x 14 = 658 blocks per layer, so 48 layers per fill stays under the 32,768 limit
for y in $(seq 64 48 319); do
  top=$((y + 47)); [ $top -gt 319 ] && top=319
  cmd fill 449 $y 1162 495 $top 1175 air
done
cmd say Area cleared from Y 64 to the sky
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
