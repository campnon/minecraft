#!/usr/bin/env bash
# Places filled shulker boxes with the build materials, starting at -126 96 -263
# Run on the Docker host:
#   bash fill_shulkers_java.sh            (first box at -126 96 -263)
#   bash fill_shulkers_java.sh X Y Z      (first box at X Y Z, the rest move with it)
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
cmd forceload add $X $Z $((X+8)) $Z
sleep 3
# shulker box 1 at -126 96 -263
cmd setblock $X $Y $Z air
cmd setblock $X $Y $Z brown_shulker_box
cmd item replace block $X $Y $Z container.0 with stripped_spruce_log 64
cmd item replace block $X $Y $Z container.1 with stripped_spruce_log 64
cmd item replace block $X $Y $Z container.2 with stripped_spruce_log 64
cmd item replace block $X $Y $Z container.3 with stripped_spruce_log 64
cmd item replace block $X $Y $Z container.4 with stripped_spruce_log 64
cmd item replace block $X $Y $Z container.5 with stripped_spruce_log 64
cmd item replace block $X $Y $Z container.6 with stripped_spruce_log 64
cmd item replace block $X $Y $Z container.7 with stripped_spruce_log 64
cmd item replace block $X $Y $Z container.8 with stripped_spruce_log 64
cmd item replace block $X $Y $Z container.9 with stripped_spruce_log 23
cmd item replace block $X $Y $Z container.10 with spruce_stairs 64
cmd item replace block $X $Y $Z container.11 with spruce_stairs 64
cmd item replace block $X $Y $Z container.12 with spruce_stairs 64
cmd item replace block $X $Y $Z container.13 with spruce_stairs 64
cmd item replace block $X $Y $Z container.14 with spruce_stairs 64
cmd item replace block $X $Y $Z container.15 with spruce_stairs 64
cmd item replace block $X $Y $Z container.16 with spruce_stairs 64
cmd item replace block $X $Y $Z container.17 with spruce_stairs 64
cmd item replace block $X $Y $Z container.18 with spruce_stairs 64
cmd item replace block $X $Y $Z container.19 with spruce_stairs 6
cmd item replace block $X $Y $Z container.20 with spruce_trapdoor 64
cmd item replace block $X $Y $Z container.21 with spruce_trapdoor 64
cmd item replace block $X $Y $Z container.22 with spruce_trapdoor 64
cmd item replace block $X $Y $Z container.23 with spruce_trapdoor 64
cmd item replace block $X $Y $Z container.24 with spruce_trapdoor 64
cmd item replace block $X $Y $Z container.25 with spruce_trapdoor 26
cmd item replace block $X $Y $Z container.26 with spruce_slab 64
# shulker box 2 at -124 96 -263
cmd setblock $((X+2)) $Y $Z air
cmd setblock $((X+2)) $Y $Z orange_shulker_box
cmd item replace block $((X+2)) $Y $Z container.0 with spruce_slab 64
cmd item replace block $((X+2)) $Y $Z container.1 with spruce_slab 64
cmd item replace block $((X+2)) $Y $Z container.2 with spruce_slab 64
cmd item replace block $((X+2)) $Y $Z container.3 with spruce_slab 43
cmd item replace block $((X+2)) $Y $Z container.4 with deepslate_brick_stairs 64
cmd item replace block $((X+2)) $Y $Z container.5 with deepslate_brick_stairs 64
cmd item replace block $((X+2)) $Y $Z container.6 with deepslate_brick_stairs 64
cmd item replace block $((X+2)) $Y $Z container.7 with deepslate_brick_stairs 7
cmd item replace block $((X+2)) $Y $Z container.8 with deepslate_tile_stairs 64
cmd item replace block $((X+2)) $Y $Z container.9 with deepslate_tile_stairs 64
cmd item replace block $((X+2)) $Y $Z container.10 with deepslate_tile_stairs 20
cmd item replace block $((X+2)) $Y $Z container.11 with spruce_planks 61
cmd item replace block $((X+2)) $Y $Z container.12 with flowering_azalea_leaves 59
cmd item replace block $((X+2)) $Y $Z container.13 with stone_bricks 54
cmd item replace block $((X+2)) $Y $Z container.14 with spruce_sign 16
cmd item replace block $((X+2)) $Y $Z container.15 with spruce_sign 16
cmd item replace block $((X+2)) $Y $Z container.16 with spruce_sign 16
cmd item replace block $((X+2)) $Y $Z container.17 with spruce_sign 1
cmd item replace block $((X+2)) $Y $Z container.18 with glass_pane 48
cmd item replace block $((X+2)) $Y $Z container.19 with azalea_leaves 39
cmd item replace block $((X+2)) $Y $Z container.20 with candle 33
cmd item replace block $((X+2)) $Y $Z container.21 with red_carpet 29
cmd item replace block $((X+2)) $Y $Z container.22 with andesite 28
cmd item replace block $((X+2)) $Y $Z container.23 with spruce_fence_gate 26
cmd item replace block $((X+2)) $Y $Z container.24 with lantern 26
cmd item replace block $((X+2)) $Y $Z container.25 with stone_brick_stairs 25
cmd item replace block $((X+2)) $Y $Z container.26 with glow_berries 24
# shulker box 3 at -122 96 -263
cmd setblock $((X+4)) $Y $Z air
cmd setblock $((X+4)) $Y $Z light_gray_shulker_box
cmd item replace block $((X+4)) $Y $Z container.0 with cherry_leaves 20
cmd item replace block $((X+4)) $Y $Z container.1 with chest 20
cmd item replace block $((X+4)) $Y $Z container.2 with bookshelf 19
cmd item replace block $((X+4)) $Y $Z container.3 with spruce_hanging_sign 16
cmd item replace block $((X+4)) $Y $Z container.4 with spruce_hanging_sign 2
cmd item replace block $((X+4)) $Y $Z container.5 with moss_carpet 17
cmd item replace block $((X+4)) $Y $Z container.6 with gravel 16
cmd item replace block $((X+4)) $Y $Z container.7 with cracked_stone_bricks 16
cmd item replace block $((X+4)) $Y $Z container.8 with polished_andesite_stairs 16
cmd item replace block $((X+4)) $Y $Z container.9 with stone_button 15
cmd item replace block $((X+4)) $Y $Z container.10 with oak_fence_gate 14
cmd item replace block $((X+4)) $Y $Z container.11 with oak_trapdoor 13
cmd item replace block $((X+4)) $Y $Z container.12 with grass_block 11
cmd item replace block $((X+4)) $Y $Z container.13 with sea_pickle 11
cmd item replace block $((X+4)) $Y $Z container.14 with cobblestone 10
cmd item replace block $((X+4)) $Y $Z container.15 with spruce_fence 10
cmd item replace block $((X+4)) $Y $Z container.16 with iron_chain 10
cmd item replace block $((X+4)) $Y $Z container.17 with polished_andesite 9
cmd item replace block $((X+4)) $Y $Z container.18 with brown_carpet 9
cmd item replace block $((X+4)) $Y $Z container.19 with green_banner 9
cmd item replace block $((X+4)) $Y $Z container.20 with loom 9
cmd item replace block $((X+4)) $Y $Z container.21 with lectern 8
cmd item replace block $((X+4)) $Y $Z container.22 with flower_pot 8
cmd item replace block $((X+4)) $Y $Z container.23 with lily_pad 7
cmd item replace block $((X+4)) $Y $Z container.24 with mossy_stone_brick_stairs 6
cmd item replace block $((X+4)) $Y $Z container.25 with mossy_stone_bricks 6
cmd item replace block $((X+4)) $Y $Z container.26 with hay_block 6
# shulker box 4 at -120 96 -263
cmd setblock $((X+6)) $Y $Z air
cmd setblock $((X+6)) $Y $Z green_shulker_box
cmd item replace block $((X+6)) $Y $Z container.0 with ladder 5
cmd item replace block $((X+6)) $Y $Z container.1 with seagrass 4
cmd item replace block $((X+6)) $Y $Z container.2 with stone_brick_slab 4
cmd item replace block $((X+6)) $Y $Z container.3 with short_grass 4
cmd item replace block $((X+6)) $Y $Z container.4 with dead_bush 4
cmd item replace block $((X+6)) $Y $Z container.5 with andesite_stairs 4
cmd item replace block $((X+6)) $Y $Z container.6 with fletching_table 3
cmd item replace block $((X+6)) $Y $Z container.7 with blast_furnace 3
cmd item replace block $((X+6)) $Y $Z container.8 with melon 3
cmd item replace block $((X+6)) $Y $Z container.9 with pumpkin 3
cmd item replace block $((X+6)) $Y $Z container.10 with composter 3
cmd item replace block $((X+6)) $Y $Z container.11 with barrel 3
cmd item replace block $((X+6)) $Y $Z container.12 with orange_concrete 2
cmd item replace block $((X+6)) $Y $Z container.13 with honey_block 2
cmd item replace block $((X+6)) $Y $Z container.14 with polished_andesite_slab 2
cmd item replace block $((X+6)) $Y $Z container.15 with cauldron 2
cmd item replace block $((X+6)) $Y $Z container.16 with campfire 2
cmd item replace block $((X+6)) $Y $Z container.17 with large_fern 2
cmd item replace block $((X+6)) $Y $Z container.18 with fern 2
cmd item replace block $((X+6)) $Y $Z container.19 with tall_grass 2
cmd item replace block $((X+6)) $Y $Z container.20 with cherry_sapling 2
cmd item replace block $((X+6)) $Y $Z container.21 with cartography_table 2
cmd item replace block $((X+6)) $Y $Z container.22 with decorated_pot 2
cmd item replace block $((X+6)) $Y $Z container.23 with red_mushroom 2
cmd item replace block $((X+6)) $Y $Z container.24 with sea_lantern 1
cmd item replace block $((X+6)) $Y $Z container.25 with tube_coral_fan 1
cmd item replace block $((X+6)) $Y $Z container.26 with horn_coral_fan 1
# shulker box 5 at -118 96 -263
cmd setblock $((X+8)) $Y $Z air
cmd setblock $((X+8)) $Y $Z light_blue_shulker_box
cmd item replace block $((X+8)) $Y $Z container.0 with smithing_table 1
cmd item replace block $((X+8)) $Y $Z container.1 with grindstone 1
cmd item replace block $((X+8)) $Y $Z container.2 with stone_pressure_plate 1
cmd item replace block $((X+8)) $Y $Z container.3 with anvil 1
cmd item replace block $((X+8)) $Y $Z container.4 with magma_block 1
cmd item replace block $((X+8)) $Y $Z container.5 with amethyst_cluster 1
cmd item replace block $((X+8)) $Y $Z container.6 with bell 1
cmd item replace block $((X+8)) $Y $Z container.7 with deepslate_brick_wall 1
cmd item replace block $((X+8)) $Y $Z container.8 with lightning_rod 1
cmd forceload remove $X $Z $((X+8)) $Z
cmd say Shulker boxes placed: 5 boxes - break them to pick up from $X $Y $Z to $((X+8)) $Y $Z
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
