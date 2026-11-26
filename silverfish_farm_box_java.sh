#!/usr/bin/env bash
# Places a lime shulker box with the silverfish farm materials at -112 96 -327
C="${C:-minecraft-mc-1}"
[ $# -eq 0 ] || [ $# -eq 3 ] || { echo "Usage: bash $0 [X Y Z]"; exit 1; }
# X Y Z = where the first box goes; everything else keeps the same layout around it
X="${1:--112}"; Y="${2:-96}"; Z="${3:--327}"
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
cmd setblock $X $Y $Z lime_shulker_box
cmd item replace block $X $Y $Z container.0 with oak_trapdoor 2
cmd item replace block $X $Y $Z container.1 with oak_fence 1
cmd item replace block $X $Y $Z container.2 with glass 1
cmd item replace block $X $Y $Z container.3 with campfire 1
cmd item replace block $X $Y $Z container.4 with water_bucket 1
cmd item replace block $X $Y $Z container.5 with armor_stand 4
cmd item replace block $X $Y $Z container.6 with 'potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $X $Y $Z container.7 with 'potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $X $Y $Z container.8 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $X $Y $Z container.9 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $X $Y $Z container.10 with redstone 6
cmd item replace block $X $Y $Z container.11 with comparator 1
cmd item replace block $X $Y $Z container.12 with redstone_torch 1
cmd item replace block $X $Y $Z container.13 with lever 1
cmd forceload remove $X $Z $X $Z
cmd say Silverfish farm box placed at $X $Y $Z
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
