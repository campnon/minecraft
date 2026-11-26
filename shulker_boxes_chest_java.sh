#!/usr/bin/env bash
# Places a purple shulker box at -270 94 -272 with 18 stacks of shulker shells + 9 stacks of chests
# (exactly enough to craft 576 shulker boxes: 2 shells + 1 chest each)
# Run on the Docker host:  bash shulker_shells_box_java.sh
C="${C:-minecraft-mc-1}"
X="${1:--270}"; Y="${2:-94}"; Z="${3:--272}"
FAILS=0
# Sends one command over RCON and prints it only if Minecraft reports a problem
cmd(){
  local out; out=$(docker exec "$C" rcon-cli "$*" 2>&1) || true
  if printf '%s' "$out" | grep -qiE 'unknown|incorrect|expected|invalid|not a container|not loaded|outside|too many|can.t|cannot|error|fail|not found|<--'; then
    echo "  ! $* -> $out"; FAILS=$((FAILS + 1))
  fi
}
cmd forceload add $X $Z $X $Z
sleep 3
cmd setblock $X $Y $Z air
cmd setblock $X $Y $Z purple_shulker_box
for s in $(seq 0 17); do
  cmd item replace block $X $Y $Z container.$s with shulker_shell 64
done
for s in $(seq 18 26); do
  cmd item replace block $X $Y $Z container.$s with chest 64
done
cmd forceload remove $X $Z $X $Z
cmd say Shulker shell box placed at $X $Y $Z
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
