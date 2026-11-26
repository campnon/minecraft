#!/usr/bin/env bash
# Silverfish farm (candle version): yellow shulker box at -277 96 -277 + potion chest at -276 96 -277
# Run on the Docker host:
#   bash silverfish_farm2_java.sh            (first box at -277 96 -277)
#   bash silverfish_farm2_java.sh X Y Z      (first box at X Y Z, the rest move with it)
C="${C:-minecraft-mc-1}"
[ $# -eq 0 ] || [ $# -eq 3 ] || { echo "Usage: bash $0 [X Y Z]"; exit 1; }
# X Y Z = where the first box goes; everything else keeps the same layout around it
X="${1:--277}"; Y="${2:-96}"; Z="${3:--277}"
FAILS=0
# Sends one command over RCON and prints it only if Minecraft reports a problem
cmd(){
  local out; out=$(docker exec "$C" rcon-cli "$*" 2>&1) || true
  if printf '%s' "$out" | grep -qiE 'unknown|incorrect|expected|invalid|not a container|not loaded|outside|too many|can.t|cannot|error|fail|not found|<--'; then
    echo "  ! $* -> $out"; FAILS=$((FAILS + 1))
  fi
}
cmd forceload add $X $Z $((X+1)) $Z
sleep 3
# shulker box
cmd setblock $X $Y $Z air
cmd setblock $X $Y $Z yellow_shulker_box
cmd item replace block $X $Y $Z container.0 with stone 10
cmd item replace block $X $Y $Z container.1 with soul_sand 1
cmd item replace block $X $Y $Z container.2 with campfire 1
cmd item replace block $X $Y $Z container.3 with flint_and_steel 1
cmd item replace block $X $Y $Z container.4 with candle 1
cmd item replace block $X $Y $Z container.5 with 'tipped_arrow[potion_contents={potion:"minecraft:strong_harming"}]' 1
cmd item replace block $X $Y $Z container.6 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $X $Y $Z container.7 with water_bucket 1
cmd item replace block $X $Y $Z container.8 with water_bucket 1
cmd item replace block $X $Y $Z container.9 with armor_stand 4
# potion chest
cmd setblock $((X+1)) $Y $Z air
cmd setblock $((X+1)) $Y $Z chest
cmd item replace block $((X+1)) $Y $Z container.0 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.1 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.2 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.3 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.4 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.5 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.6 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.7 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.8 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.9 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.10 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.11 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.12 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.13 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.14 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.15 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.16 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.17 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.18 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.19 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.20 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.21 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.22 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.23 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.24 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.25 with 'splash_potion[potion_contents={potion:"minecraft:infested"}]' 1
cmd item replace block $((X+1)) $Y $Z container.26 with 'tipped_arrow[potion_contents={potion:"minecraft:strong_harming"}]' 64
cmd forceload remove $X $Z $((X+1)) $Z
cmd say Silverfish farm box and potion chest placed at $X $Y $Z
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
