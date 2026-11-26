#!/usr/bin/env bash
# Villager trading supplies: workstation chest at -131 96 -264 + 4 full shulker boxes to the west
# Run on the Docker host:
#   bash villager_trades_java.sh            (first box at -131 96 -264)
#   bash villager_trades_java.sh X Y Z      (first box at X Y Z, the rest move with it)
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
cmd forceload add $((X-8)) $Z $X $Z
sleep 3
# workstation chest
cmd setblock $X $Y $Z air
cmd setblock $X $Y $Z chest
cmd item replace block $X $Y $Z container.0 with composter 4
cmd item replace block $X $Y $Z container.1 with barrel 4
cmd item replace block $X $Y $Z container.2 with lectern 4
cmd item replace block $X $Y $Z container.3 with cartography_table 4
cmd item replace block $X $Y $Z container.4 with brewing_stand 4
cmd item replace block $X $Y $Z container.5 with blast_furnace 4
cmd item replace block $X $Y $Z container.6 with grindstone 4
cmd item replace block $X $Y $Z container.7 with smithing_table 4
cmd item replace block $X $Y $Z container.8 with stonecutter 4
cmd item replace block $X $Y $Z container.9 with fletching_table 4
cmd item replace block $X $Y $Z container.10 with loom 4
cmd item replace block $X $Y $Z container.11 with cauldron 4
cmd item replace block $X $Y $Z container.12 with smoker 4
# brown box (Farmer food) at -133 96 -264
cmd setblock $((X-2)) $Y $Z air
cmd setblock $((X-2)) $Y $Z brown_shulker_box
cmd item replace block $((X-2)) $Y $Z container.0 with wheat 64
cmd item replace block $((X-2)) $Y $Z container.1 with wheat 64
cmd item replace block $((X-2)) $Y $Z container.2 with wheat 64
cmd item replace block $((X-2)) $Y $Z container.3 with wheat 64
cmd item replace block $((X-2)) $Y $Z container.4 with wheat 64
cmd item replace block $((X-2)) $Y $Z container.5 with wheat 64
cmd item replace block $((X-2)) $Y $Z container.6 with carrot 64
cmd item replace block $((X-2)) $Y $Z container.7 with carrot 64
cmd item replace block $((X-2)) $Y $Z container.8 with carrot 64
cmd item replace block $((X-2)) $Y $Z container.9 with carrot 64
cmd item replace block $((X-2)) $Y $Z container.10 with carrot 64
cmd item replace block $((X-2)) $Y $Z container.11 with potato 64
cmd item replace block $((X-2)) $Y $Z container.12 with potato 64
cmd item replace block $((X-2)) $Y $Z container.13 with potato 64
cmd item replace block $((X-2)) $Y $Z container.14 with potato 64
cmd item replace block $((X-2)) $Y $Z container.15 with potato 64
cmd item replace block $((X-2)) $Y $Z container.16 with beetroot 64
cmd item replace block $((X-2)) $Y $Z container.17 with beetroot 64
cmd item replace block $((X-2)) $Y $Z container.18 with beetroot 64
cmd item replace block $((X-2)) $Y $Z container.19 with beetroot 64
cmd item replace block $((X-2)) $Y $Z container.20 with beetroot 64
cmd item replace block $((X-2)) $Y $Z container.21 with pumpkin 64
cmd item replace block $((X-2)) $Y $Z container.22 with pumpkin 64
cmd item replace block $((X-2)) $Y $Z container.23 with pumpkin 64
cmd item replace block $((X-2)) $Y $Z container.24 with melon 64
cmd item replace block $((X-2)) $Y $Z container.25 with melon 64
cmd item replace block $((X-2)) $Y $Z container.26 with melon 64
# white box (Librarian / Cartographer / Cleric) at -135 96 -264
cmd setblock $((X-4)) $Y $Z air
cmd setblock $((X-4)) $Y $Z white_shulker_box
cmd item replace block $((X-4)) $Y $Z container.0 with paper 64
cmd item replace block $((X-4)) $Y $Z container.1 with paper 64
cmd item replace block $((X-4)) $Y $Z container.2 with paper 64
cmd item replace block $((X-4)) $Y $Z container.3 with paper 64
cmd item replace block $((X-4)) $Y $Z container.4 with paper 64
cmd item replace block $((X-4)) $Y $Z container.5 with paper 64
cmd item replace block $((X-4)) $Y $Z container.6 with paper 64
cmd item replace block $((X-4)) $Y $Z container.7 with paper 64
cmd item replace block $((X-4)) $Y $Z container.8 with paper 64
cmd item replace block $((X-4)) $Y $Z container.9 with paper 64
cmd item replace block $((X-4)) $Y $Z container.10 with book 64
cmd item replace block $((X-4)) $Y $Z container.11 with book 64
cmd item replace block $((X-4)) $Y $Z container.12 with book 64
cmd item replace block $((X-4)) $Y $Z container.13 with book 64
cmd item replace block $((X-4)) $Y $Z container.14 with glass_pane 64
cmd item replace block $((X-4)) $Y $Z container.15 with glass_pane 64
cmd item replace block $((X-4)) $Y $Z container.16 with glass_pane 64
cmd item replace block $((X-4)) $Y $Z container.17 with glass_pane 64
cmd item replace block $((X-4)) $Y $Z container.18 with glass_pane 64
cmd item replace block $((X-4)) $Y $Z container.19 with rotten_flesh 64
cmd item replace block $((X-4)) $Y $Z container.20 with rotten_flesh 64
cmd item replace block $((X-4)) $Y $Z container.21 with rotten_flesh 64
cmd item replace block $((X-4)) $Y $Z container.22 with rotten_flesh 64
cmd item replace block $((X-4)) $Y $Z container.23 with glass_bottle 64
cmd item replace block $((X-4)) $Y $Z container.24 with glass_bottle 64
cmd item replace block $((X-4)) $Y $Z container.25 with glass_bottle 64
cmd item replace block $((X-4)) $Y $Z container.26 with glass_bottle 64
# gray box (Smiths / Mason / Cleric) at -137 96 -264
cmd setblock $((X-6)) $Y $Z air
cmd setblock $((X-6)) $Y $Z gray_shulker_box
cmd item replace block $((X-6)) $Y $Z container.0 with coal 64
cmd item replace block $((X-6)) $Y $Z container.1 with coal 64
cmd item replace block $((X-6)) $Y $Z container.2 with coal 64
cmd item replace block $((X-6)) $Y $Z container.3 with coal 64
cmd item replace block $((X-6)) $Y $Z container.4 with coal 64
cmd item replace block $((X-6)) $Y $Z container.5 with coal 64
cmd item replace block $((X-6)) $Y $Z container.6 with coal 64
cmd item replace block $((X-6)) $Y $Z container.7 with coal 64
cmd item replace block $((X-6)) $Y $Z container.8 with iron_ingot 64
cmd item replace block $((X-6)) $Y $Z container.9 with iron_ingot 64
cmd item replace block $((X-6)) $Y $Z container.10 with iron_ingot 64
cmd item replace block $((X-6)) $Y $Z container.11 with iron_ingot 64
cmd item replace block $((X-6)) $Y $Z container.12 with iron_ingot 64
cmd item replace block $((X-6)) $Y $Z container.13 with iron_ingot 64
cmd item replace block $((X-6)) $Y $Z container.14 with clay_ball 64
cmd item replace block $((X-6)) $Y $Z container.15 with clay_ball 64
cmd item replace block $((X-6)) $Y $Z container.16 with clay_ball 64
cmd item replace block $((X-6)) $Y $Z container.17 with clay_ball 64
cmd item replace block $((X-6)) $Y $Z container.18 with clay_ball 64
cmd item replace block $((X-6)) $Y $Z container.19 with stone 64
cmd item replace block $((X-6)) $Y $Z container.20 with stone 64
cmd item replace block $((X-6)) $Y $Z container.21 with stone 64
cmd item replace block $((X-6)) $Y $Z container.22 with stone 64
cmd item replace block $((X-6)) $Y $Z container.23 with stone 64
cmd item replace block $((X-6)) $Y $Z container.24 with gold_ingot 64
cmd item replace block $((X-6)) $Y $Z container.25 with gold_ingot 64
cmd item replace block $((X-6)) $Y $Z container.26 with gold_ingot 64
# lime box (Fletcher / Shepherd / Leather / Butcher / Fisher) at -139 96 -264
cmd setblock $((X-8)) $Y $Z air
cmd setblock $((X-8)) $Y $Z lime_shulker_box
cmd item replace block $((X-8)) $Y $Z container.0 with stick 64
cmd item replace block $((X-8)) $Y $Z container.1 with stick 64
cmd item replace block $((X-8)) $Y $Z container.2 with stick 64
cmd item replace block $((X-8)) $Y $Z container.3 with stick 64
cmd item replace block $((X-8)) $Y $Z container.4 with stick 64
cmd item replace block $((X-8)) $Y $Z container.5 with stick 64
cmd item replace block $((X-8)) $Y $Z container.6 with string 64
cmd item replace block $((X-8)) $Y $Z container.7 with string 64
cmd item replace block $((X-8)) $Y $Z container.8 with string 64
cmd item replace block $((X-8)) $Y $Z container.9 with string 64
cmd item replace block $((X-8)) $Y $Z container.10 with flint 64
cmd item replace block $((X-8)) $Y $Z container.11 with flint 64
cmd item replace block $((X-8)) $Y $Z container.12 with flint 64
cmd item replace block $((X-8)) $Y $Z container.13 with flint 64
cmd item replace block $((X-8)) $Y $Z container.14 with white_wool 64
cmd item replace block $((X-8)) $Y $Z container.15 with white_wool 64
cmd item replace block $((X-8)) $Y $Z container.16 with white_wool 64
cmd item replace block $((X-8)) $Y $Z container.17 with white_wool 64
cmd item replace block $((X-8)) $Y $Z container.18 with leather 64
cmd item replace block $((X-8)) $Y $Z container.19 with leather 64
cmd item replace block $((X-8)) $Y $Z container.20 with leather 64
cmd item replace block $((X-8)) $Y $Z container.21 with chicken 64
cmd item replace block $((X-8)) $Y $Z container.22 with chicken 64
cmd item replace block $((X-8)) $Y $Z container.23 with chicken 64
cmd item replace block $((X-8)) $Y $Z container.24 with cod 64
cmd item replace block $((X-8)) $Y $Z container.25 with cod 64
cmd item replace block $((X-8)) $Y $Z container.26 with cod 64
cmd forceload remove $((X-8)) $Z $X $Z
cmd say Villager trade supplies placed at $X $Y $Z
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
