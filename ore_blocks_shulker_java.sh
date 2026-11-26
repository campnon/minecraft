#!/usr/bin/env bash
# Places a yellow shulker box of ore storage blocks at -126 96 -263
# Run on the Docker host:
#   bash ore_blocks_shulker_java.sh            (first box at -126 96 -263)
#   bash ore_blocks_shulker_java.sh X Y Z      (first box at X Y Z, the rest move with it)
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
cmd setblock $X $Y $Z yellow_shulker_box
cmd item replace block $X $Y $Z container.0 with iron_block 64
cmd item replace block $X $Y $Z container.1 with iron_block 64
cmd item replace block $X $Y $Z container.2 with iron_block 64
cmd item replace block $X $Y $Z container.3 with gold_block 64
cmd item replace block $X $Y $Z container.4 with gold_block 64
cmd item replace block $X $Y $Z container.5 with gold_block 64
cmd item replace block $X $Y $Z container.6 with copper_block 64
cmd item replace block $X $Y $Z container.7 with copper_block 64
cmd item replace block $X $Y $Z container.8 with copper_block 64
cmd item replace block $X $Y $Z container.9 with diamond_block 64
cmd item replace block $X $Y $Z container.10 with diamond_block 64
cmd item replace block $X $Y $Z container.11 with diamond_block 64
cmd item replace block $X $Y $Z container.12 with emerald_block 64
cmd item replace block $X $Y $Z container.13 with emerald_block 64
cmd item replace block $X $Y $Z container.14 with emerald_block 64
cmd item replace block $X $Y $Z container.15 with netherite_block 64
cmd item replace block $X $Y $Z container.16 with netherite_block 64
cmd item replace block $X $Y $Z container.17 with netherite_block 64
cmd item replace block $X $Y $Z container.18 with redstone_block 64
cmd item replace block $X $Y $Z container.19 with redstone_block 64
cmd item replace block $X $Y $Z container.20 with redstone_block 64
cmd item replace block $X $Y $Z container.21 with lapis_block 64
cmd item replace block $X $Y $Z container.22 with lapis_block 64
cmd item replace block $X $Y $Z container.23 with lapis_block 64
cmd item replace block $X $Y $Z container.24 with coal_block 64
cmd item replace block $X $Y $Z container.25 with coal_block 64
cmd item replace block $X $Y $Z container.26 with coal_block 64
cmd forceload remove $X $Z $X $Z
cmd say Ore block shulker placed at $X $Y $Z - break it to pick up
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
