#!/usr/bin/env bash
# Places a pink shulker box of healing and regeneration potions at -131 96 -264
# Run on the Docker host:
#   bash potions_shulker_java.sh            (first box at -131 96 -264)
#   bash potions_shulker_java.sh X Y Z      (first box at X Y Z, the rest move with it)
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
cmd setblock $X $Y $Z pink_shulker_box
cmd item replace block $X $Y $Z container.0 with 'potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.1 with 'potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.2 with 'potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.3 with 'potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.4 with 'potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.5 with 'potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.6 with 'potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.7 with 'potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.8 with 'potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.9 with 'splash_potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.10 with 'splash_potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.11 with 'splash_potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.12 with 'splash_potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.13 with 'splash_potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.14 with 'splash_potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.15 with 'splash_potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.16 with 'splash_potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.17 with 'splash_potion[potion_contents={potion:"minecraft:strong_healing"}]' 1
cmd item replace block $X $Y $Z container.18 with 'potion[potion_contents={potion:"minecraft:strong_regeneration"}]' 1
cmd item replace block $X $Y $Z container.19 with 'potion[potion_contents={potion:"minecraft:strong_regeneration"}]' 1
cmd item replace block $X $Y $Z container.20 with 'potion[potion_contents={potion:"minecraft:strong_regeneration"}]' 1
cmd item replace block $X $Y $Z container.21 with 'potion[potion_contents={potion:"minecraft:strong_regeneration"}]' 1
cmd item replace block $X $Y $Z container.22 with 'potion[potion_contents={potion:"minecraft:strong_regeneration"}]' 1
cmd item replace block $X $Y $Z container.23 with 'potion[potion_contents={potion:"minecraft:long_regeneration"}]' 1
cmd item replace block $X $Y $Z container.24 with 'potion[potion_contents={potion:"minecraft:long_regeneration"}]' 1
cmd item replace block $X $Y $Z container.25 with 'potion[potion_contents={potion:"minecraft:long_regeneration"}]' 1
cmd item replace block $X $Y $Z container.26 with 'potion[potion_contents={potion:"minecraft:long_regeneration"}]' 1
cmd forceload remove $X $Z $X $Z
cmd say Potion shulker box placed at $X $Y $Z
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
