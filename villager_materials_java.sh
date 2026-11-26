#!/usr/bin/env bash
# Places shulker boxes with the villager build materials starting at -126 96 -263
# Run on the Docker host:
#   bash villager_materials_java.sh            (first box at -126 96 -263)
#   bash villager_materials_java.sh X Y Z      (first box at X Y Z, the rest move with it)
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
cmd forceload add $X $Z $((X+2)) $Z
sleep 3
# box 1 (lime) at -126 96 -263
cmd setblock $X $Y $Z air
cmd setblock $X $Y $Z lime_shulker_box
cmd item replace block $X $Y $Z container.0 with oak_leaves 64
cmd item replace block $X $Y $Z container.1 with oak_leaves 64
cmd item replace block $X $Y $Z container.2 with oak_leaves 12
cmd item replace block $X $Y $Z container.3 with cobblestone 40
cmd item replace block $X $Y $Z container.4 with red_bed 1
cmd item replace block $X $Y $Z container.5 with red_bed 1
cmd item replace block $X $Y $Z container.6 with red_bed 1
cmd item replace block $X $Y $Z container.7 with red_bed 1
cmd item replace block $X $Y $Z container.8 with red_bed 1
cmd item replace block $X $Y $Z container.9 with red_bed 1
cmd item replace block $X $Y $Z container.10 with red_bed 1
cmd item replace block $X $Y $Z container.11 with red_bed 1
cmd item replace block $X $Y $Z container.12 with red_bed 1
cmd item replace block $X $Y $Z container.13 with red_bed 1
cmd item replace block $X $Y $Z container.14 with red_bed 1
cmd item replace block $X $Y $Z container.15 with red_bed 1
cmd item replace block $X $Y $Z container.16 with red_bed 1
cmd item replace block $X $Y $Z container.17 with red_bed 1
cmd item replace block $X $Y $Z container.18 with red_bed 1
cmd item replace block $X $Y $Z container.19 with red_bed 1
cmd item replace block $X $Y $Z container.20 with red_bed 1
cmd item replace block $X $Y $Z container.21 with red_bed 1
cmd item replace block $X $Y $Z container.22 with red_bed 1
cmd item replace block $X $Y $Z container.23 with red_bed 1
cmd item replace block $X $Y $Z container.24 with composter 2
cmd item replace block $X $Y $Z container.25 with smoker 2
cmd item replace block $X $Y $Z container.26 with blast_furnace 2
# box 2 (cyan) at -124 96 -263
cmd setblock $((X+2)) $Y $Z air
cmd setblock $((X+2)) $Y $Z cyan_shulker_box
cmd item replace block $((X+2)) $Y $Z container.0 with cartography_table 2
cmd item replace block $((X+2)) $Y $Z container.1 with fletching_table 2
cmd item replace block $((X+2)) $Y $Z container.2 with smithing_table 2
cmd item replace block $((X+2)) $Y $Z container.3 with loom 2
cmd item replace block $((X+2)) $Y $Z container.4 with barrel 2
cmd item replace block $((X+2)) $Y $Z container.5 with grindstone 2
cmd item replace block $((X+2)) $Y $Z container.6 with lectern 2
cmd item replace block $((X+2)) $Y $Z container.7 with glass 15
cmd item replace block $((X+2)) $Y $Z container.8 with oak_sign 6
cmd item replace block $((X+2)) $Y $Z container.9 with oak_slab 5
cmd item replace block $((X+2)) $Y $Z container.10 with ladder 3
cmd item replace block $((X+2)) $Y $Z container.11 with chest 2
cmd item replace block $((X+2)) $Y $Z container.12 with torch 2
cmd item replace block $((X+2)) $Y $Z container.13 with water_bucket 1
cmd item replace block $((X+2)) $Y $Z container.14 with water_bucket 1
cmd item replace block $((X+2)) $Y $Z container.15 with hopper 1
cmd item replace block $((X+2)) $Y $Z container.16 with lava_bucket 1
cmd item replace block $((X+2)) $Y $Z container.17 with oak_trapdoor 1
cmd item replace block $((X+2)) $Y $Z container.18 with carrot 64
cmd item replace block $((X+2)) $Y $Z container.19 with potato 64
cmd item replace block $((X+2)) $Y $Z container.20 with cod 64
cmd item replace block $((X+2)) $Y $Z container.21 with villager_spawn_egg 50
cmd forceload remove $X $Z $((X+2)) $Z
cmd say Villager build materials placed - break the boxes to pick up
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
