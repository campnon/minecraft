#!/usr/bin/env bash
# Places a chest at -131 96 -264 holding 10 empty white shulker boxes
# Run on the Docker host:
#   bash white_shulkers_chest_java.sh            (first box at -131 96 -264)
#   bash white_shulkers_chest_java.sh X Y Z      (first box at X Y Z, the rest move with it)
C="${C:-minecraft-mc-1}"
[ $# -eq 0 ] || [ $# -eq 3 ] || { echo "Usage: bash $0 [X Y Z]"; exit 1; }
# X Y Z = where the first box goes; everything else keeps the same layout around it
X="${1:--131}"; Y="${2:-96}"; Z="${3:--264}"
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
cmd setblock $X $Y $Z chest
for s in $(seq 0 9); do
  cmd item replace block $X $Y $Z container.$s with white_shulker_box 1
done
cmd forceload remove $X $Z $X $Z
cmd say Chest with 10 white shulker boxes placed at $X $Y $Z
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
