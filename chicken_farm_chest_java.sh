#!/usr/bin/env bash
# Places a chest of chicken farm supplies at -126 96 -263
# Run on the Docker host:
#   bash chicken_farm_chest_java.sh            (first box at -126 96 -263)
#   bash chicken_farm_chest_java.sh X Y Z      (first box at X Y Z, the rest move with it)
C="${C:-minecraft-mc-1}"
[ $# -eq 0 ] || [ $# -eq 3 ] || { echo "Usage: bash $0 [X Y Z]"; exit 1; }
# X Y Z = where the first box goes; everything else keeps the same layout around it
X="${1:--126}"; Y="${2:-96}"; Z="${3:--263}"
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
cmd item replace block $X $Y $Z container.0 with chest 2
cmd item replace block $X $Y $Z container.1 with hopper 2
cmd item replace block $X $Y $Z container.2 with smooth_stone_slab 5
cmd item replace block $X $Y $Z container.3 with dispenser 2
cmd item replace block $X $Y $Z container.4 with observer 3
cmd item replace block $X $Y $Z container.5 with stone_button 1
cmd item replace block $X $Y $Z container.6 with oak_trapdoor 2
cmd item replace block $X $Y $Z container.7 with glass 5
cmd item replace block $X $Y $Z container.8 with lava_bucket 1
cmd item replace block $X $Y $Z container.9 with smooth_stone 6
cmd item replace block $X $Y $Z container.10 with chicken_spawn_egg 20
cmd forceload remove $X $Z $X $Z
cmd say Chicken farm supplies chest placed at $X $Y $Z
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
