#!/usr/bin/env bash
# Places a red shulker box of Nether supplies IN THE NETHER at -716 65 -820
# Run on the Docker host:
#   bash nether_kit_java.sh            (first box at -716 65 -820)
#   bash nether_kit_java.sh X Y Z      (first box at X Y Z, the rest move with it)
C="${C:-minecraft-mc-1}"
[ $# -eq 0 ] || [ $# -eq 3 ] || { echo "Usage: bash $0 [X Y Z]"; exit 1; }
# X Y Z = where the first box goes; everything else keeps the same layout around it
X="${1:--716}"; Y="${2:-65}"; Z="${3:--820}"
FAILS=0
# Sends one command over RCON and prints it only if Minecraft reports a problem
cmd(){
  local out; out=$(docker exec "$C" rcon-cli execute in minecraft:the_nether run "$*" 2>&1) || true
  if printf '%s' "$out" | grep -qiE 'unknown|incorrect|expected|invalid|not a container|not loaded|outside|too many|can.t|cannot|error|fail|not found|<--'; then
    echo "  ! $* -> $out"; FAILS=$((FAILS + 1))
  fi
}
cmd forceload add $X $Z $X $Z
sleep 3
cmd setblock $X $Y $Z air
cmd setblock $X $Y $Z red_shulker_box
cmd item replace block $X $Y $Z container.0 with obsidian 14
cmd item replace block $X $Y $Z container.1 with flint_and_steel 1
cmd item replace block $X $Y $Z container.2 with 'potion[potion_contents={potion:"minecraft:long_fire_resistance"}]' 1
cmd item replace block $X $Y $Z container.3 with 'potion[potion_contents={potion:"minecraft:long_fire_resistance"}]' 1
cmd item replace block $X $Y $Z container.4 with 'potion[potion_contents={potion:"minecraft:long_fire_resistance"}]' 1
cmd item replace block $X $Y $Z container.5 with 'potion[potion_contents={potion:"minecraft:long_fire_resistance"}]' 1
cmd item replace block $X $Y $Z container.6 with 'potion[potion_contents={potion:"minecraft:long_fire_resistance"}]' 1
cmd item replace block $X $Y $Z container.7 with 'potion[potion_contents={potion:"minecraft:long_fire_resistance"}]' 1
cmd item replace block $X $Y $Z container.8 with golden_apple 16
cmd item replace block $X $Y $Z container.9 with cooked_beef 64
cmd item replace block $X $Y $Z container.10 with cobblestone 64
cmd item replace block $X $Y $Z container.11 with cobblestone 64
cmd item replace block $X $Y $Z container.12 with torch 64
cmd item replace block $X $Y $Z container.13 with golden_helmet 1
cmd item replace block $X $Y $Z container.14 with gold_ingot 64
cmd item replace block $X $Y $Z container.15 with ender_pearl 16
cmd forceload remove $X $Z $X $Z
cmd say Nether kit placed in the Nether at $X $Y $Z
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
