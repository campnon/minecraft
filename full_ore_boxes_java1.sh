#!/usr/bin/env bash
# Places 11 shulker boxes, each full of one ore block, from -126 96 -263 along +X
# Run on the Docker host:
#   bash full_ore_boxes_java1.sh            (first box at -126 96 -263)
#   bash full_ore_boxes_java1.sh X Y Z      (first box at X Y Z, the rest move with it)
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
cmd forceload add $X $Z $((X+20)) $Z
sleep 3
# iron_ore box at -126 96 -263
cmd setblock $X $Y $Z air
cmd setblock $X $Y $Z light_gray_shulker_box
cmd item replace block $X $Y $Z container.0 with iron_ore 64
cmd item replace block $X $Y $Z container.1 with iron_ore 64
cmd item replace block $X $Y $Z container.2 with iron_ore 64
cmd item replace block $X $Y $Z container.3 with iron_ore 64
cmd item replace block $X $Y $Z container.4 with iron_ore 64
cmd item replace block $X $Y $Z container.5 with iron_ore 64
cmd item replace block $X $Y $Z container.6 with iron_ore 64
cmd item replace block $X $Y $Z container.7 with iron_ore 64
cmd item replace block $X $Y $Z container.8 with iron_ore 64
cmd item replace block $X $Y $Z container.9 with iron_ore 64
cmd item replace block $X $Y $Z container.10 with iron_ore 64
cmd item replace block $X $Y $Z container.11 with iron_ore 64
cmd item replace block $X $Y $Z container.12 with iron_ore 64
cmd item replace block $X $Y $Z container.13 with iron_ore 64
cmd item replace block $X $Y $Z container.14 with iron_ore 64
cmd item replace block $X $Y $Z container.15 with iron_ore 64
cmd item replace block $X $Y $Z container.16 with iron_ore 64
cmd item replace block $X $Y $Z container.17 with iron_ore 64
cmd item replace block $X $Y $Z container.18 with iron_ore 64
cmd item replace block $X $Y $Z container.19 with iron_ore 64
cmd item replace block $X $Y $Z container.20 with iron_ore 64
cmd item replace block $X $Y $Z container.21 with iron_ore 64
cmd item replace block $X $Y $Z container.22 with iron_ore 64
cmd item replace block $X $Y $Z container.23 with iron_ore 64
cmd item replace block $X $Y $Z container.24 with iron_ore 64
cmd item replace block $X $Y $Z container.25 with iron_ore 64
cmd item replace block $X $Y $Z container.26 with iron_ore 64
# gold_ore box at -124 96 -263
cmd setblock $((X+2)) $Y $Z air
cmd setblock $((X+2)) $Y $Z yellow_shulker_box
cmd item replace block $((X+2)) $Y $Z container.0 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.1 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.2 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.3 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.4 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.5 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.6 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.7 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.8 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.9 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.10 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.11 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.12 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.13 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.14 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.15 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.16 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.17 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.18 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.19 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.20 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.21 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.22 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.23 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.24 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.25 with gold_ore 64
cmd item replace block $((X+2)) $Y $Z container.26 with gold_ore 64
# copper_ore box at -122 96 -263
cmd setblock $((X+4)) $Y $Z air
cmd setblock $((X+4)) $Y $Z orange_shulker_box
cmd item replace block $((X+4)) $Y $Z container.0 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.1 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.2 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.3 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.4 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.5 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.6 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.7 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.8 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.9 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.10 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.11 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.12 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.13 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.14 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.15 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.16 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.17 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.18 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.19 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.20 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.21 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.22 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.23 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.24 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.25 with copper_ore 64
cmd item replace block $((X+4)) $Y $Z container.26 with copper_ore 64
# diamond_ore box at -120 96 -263
cmd setblock $((X+6)) $Y $Z air
cmd setblock $((X+6)) $Y $Z light_blue_shulker_box
cmd item replace block $((X+6)) $Y $Z container.0 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.1 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.2 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.3 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.4 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.5 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.6 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.7 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.8 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.9 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.10 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.11 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.12 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.13 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.14 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.15 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.16 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.17 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.18 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.19 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.20 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.21 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.22 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.23 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.24 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.25 with diamond_ore 64
cmd item replace block $((X+6)) $Y $Z container.26 with diamond_ore 64
# emerald_ore box at -118 96 -263
cmd setblock $((X+8)) $Y $Z air
cmd setblock $((X+8)) $Y $Z lime_shulker_box
cmd item replace block $((X+8)) $Y $Z container.0 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.1 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.2 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.3 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.4 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.5 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.6 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.7 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.8 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.9 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.10 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.11 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.12 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.13 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.14 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.15 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.16 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.17 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.18 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.19 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.20 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.21 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.22 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.23 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.24 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.25 with emerald_ore 64
cmd item replace block $((X+8)) $Y $Z container.26 with emerald_ore 64
# ancient_debris box at -116 96 -263
cmd setblock $((X+10)) $Y $Z air
cmd setblock $((X+10)) $Y $Z black_shulker_box
cmd item replace block $((X+10)) $Y $Z container.0 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.1 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.2 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.3 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.4 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.5 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.6 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.7 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.8 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.9 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.10 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.11 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.12 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.13 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.14 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.15 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.16 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.17 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.18 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.19 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.20 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.21 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.22 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.23 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.24 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.25 with ancient_debris 64
cmd item replace block $((X+10)) $Y $Z container.26 with ancient_debris 64
# redstone_ore box at -114 96 -263
cmd setblock $((X+12)) $Y $Z air
cmd setblock $((X+12)) $Y $Z red_shulker_box
cmd item replace block $((X+12)) $Y $Z container.0 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.1 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.2 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.3 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.4 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.5 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.6 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.7 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.8 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.9 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.10 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.11 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.12 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.13 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.14 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.15 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.16 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.17 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.18 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.19 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.20 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.21 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.22 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.23 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.24 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.25 with redstone_ore 64
cmd item replace block $((X+12)) $Y $Z container.26 with redstone_ore 64
# lapis_ore box at -112 96 -263
cmd setblock $((X+14)) $Y $Z air
cmd setblock $((X+14)) $Y $Z blue_shulker_box
cmd item replace block $((X+14)) $Y $Z container.0 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.1 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.2 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.3 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.4 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.5 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.6 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.7 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.8 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.9 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.10 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.11 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.12 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.13 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.14 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.15 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.16 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.17 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.18 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.19 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.20 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.21 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.22 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.23 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.24 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.25 with lapis_ore 64
cmd item replace block $((X+14)) $Y $Z container.26 with lapis_ore 64
# coal_ore box at -110 96 -263
cmd setblock $((X+16)) $Y $Z air
cmd setblock $((X+16)) $Y $Z gray_shulker_box
cmd item replace block $((X+16)) $Y $Z container.0 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.1 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.2 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.3 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.4 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.5 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.6 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.7 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.8 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.9 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.10 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.11 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.12 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.13 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.14 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.15 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.16 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.17 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.18 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.19 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.20 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.21 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.22 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.23 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.24 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.25 with coal_ore 64
cmd item replace block $((X+16)) $Y $Z container.26 with coal_ore 64
# nether_gold_ore box at -108 96 -263
cmd setblock $((X+18)) $Y $Z air
cmd setblock $((X+18)) $Y $Z brown_shulker_box
cmd item replace block $((X+18)) $Y $Z container.0 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.1 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.2 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.3 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.4 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.5 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.6 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.7 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.8 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.9 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.10 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.11 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.12 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.13 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.14 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.15 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.16 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.17 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.18 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.19 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.20 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.21 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.22 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.23 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.24 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.25 with nether_gold_ore 64
cmd item replace block $((X+18)) $Y $Z container.26 with nether_gold_ore 64
# quartz_ore box at -106 96 -263
cmd setblock $((X+20)) $Y $Z air
cmd setblock $((X+20)) $Y $Z white_shulker_box
cmd item replace block $((X+20)) $Y $Z container.0 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.1 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.2 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.3 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.4 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.5 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.6 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.7 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.8 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.9 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.10 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.11 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.12 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.13 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.14 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.15 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.16 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.17 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.18 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.19 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.20 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.21 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.22 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.23 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.24 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.25 with nether_quartz_ore 64
cmd item replace block $((X+20)) $Y $Z container.26 with nether_quartz_ore 64
cmd forceload remove $X $Z $((X+20)) $Z
cmd say 11 full ore shulker boxes placed - break them to pick up
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
