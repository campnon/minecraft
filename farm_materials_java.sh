#!/usr/bin/env bash
# Farm materials in 3 shulker boxes at X -150, Y 95, going toward lower Z:
#   -338  gray box  - glass, obsidian, glowstone, cobblestone, slabs, crimson planks, stairs, walls, soul sand, powder snow
#   -339  red box   - redstone parts + 12 lava buckets
#   -340  cyan box  - 4 tridents (Impaling V, Unbreaking III, Mending)
# Run on the Docker host:  bash farm_materials_java.sh
set -euo pipefail
C="${C:-minecraft-mc-1}"
FAILS=0
# Sends one command over RCON and prints it only if Minecraft reports a problem
cmd(){
  local out; out=$(docker exec "$C" rcon-cli "$*" 2>&1) || true
  if printf '%s' "$out" | grep -qiE 'unknown|incorrect|expected|invalid|not a container|not loaded|outside|too many|can.t|cannot|error|fail|not found|<--'; then
    echo "  ! $* -> $out"; FAILS=$((FAILS + 1))
  fi
}

cmd forceload add -150 -340 -150 -338
sleep 3

# gray box at -150 95 -338
cmd setblock -150 95 -338 air
cmd setblock -150 95 -338 gray_shulker_box
cmd item replace block -150 95 -338 container.0 with glass 64
cmd item replace block -150 95 -338 container.1 with glass 64
cmd item replace block -150 95 -338 container.2 with glass 64
cmd item replace block -150 95 -338 container.3 with glass 64
cmd item replace block -150 95 -338 container.4 with glass 64
cmd item replace block -150 95 -338 container.5 with glass 64
cmd item replace block -150 95 -338 container.6 with glass 64
cmd item replace block -150 95 -338 container.7 with glass 64
cmd item replace block -150 95 -338 container.8 with glass 15
cmd item replace block -150 95 -338 container.9 with obsidian 64
cmd item replace block -150 95 -338 container.10 with obsidian 64
cmd item replace block -150 95 -338 container.11 with obsidian 64
cmd item replace block -150 95 -338 container.12 with obsidian 64
cmd item replace block -150 95 -338 container.13 with obsidian 38
cmd item replace block -150 95 -338 container.14 with glowstone 64
cmd item replace block -150 95 -338 container.15 with glowstone 64
cmd item replace block -150 95 -338 container.16 with glowstone 38
cmd item replace block -150 95 -338 container.17 with cobblestone 59
cmd item replace block -150 95 -338 container.18 with smooth_stone_slab 30
cmd item replace block -150 95 -338 container.19 with crimson_planks 28
cmd item replace block -150 95 -338 container.20 with stone_brick_stairs 8
cmd item replace block -150 95 -338 container.21 with cobblestone_wall 6
cmd item replace block -150 95 -338 container.22 with soul_sand 3
cmd item replace block -150 95 -338 container.23 with powder_snow_bucket 1
cmd item replace block -150 95 -338 container.24 with powder_snow_bucket 1
cmd item replace block -150 95 -338 container.25 with powder_snow_bucket 1
cmd item replace block -150 95 -338 container.26 with powder_snow_bucket 1

# red box at -150 95 -339
cmd setblock -150 95 -339 air
cmd setblock -150 95 -339 red_shulker_box
cmd item replace block -150 95 -339 container.0 with redstone 33
cmd item replace block -150 95 -339 container.1 with stone_button 16
cmd item replace block -150 95 -339 container.2 with dispenser 12
cmd item replace block -150 95 -339 container.3 with redstone_torch 12
cmd item replace block -150 95 -339 container.4 with oak_trapdoor 5
cmd item replace block -150 95 -339 container.5 with iron_trapdoor 4
cmd item replace block -150 95 -339 container.6 with piston 4
cmd item replace block -150 95 -339 container.7 with redstone_lamp 3
cmd item replace block -150 95 -339 container.8 with lever 2
cmd item replace block -150 95 -339 container.9 with torch 2
cmd item replace block -150 95 -339 container.10 with comparator 2
cmd item replace block -150 95 -339 container.11 with repeater 3
cmd item replace block -150 95 -339 container.12 with lava_bucket 1
cmd item replace block -150 95 -339 container.13 with lava_bucket 1
cmd item replace block -150 95 -339 container.14 with lava_bucket 1
cmd item replace block -150 95 -339 container.15 with lava_bucket 1
cmd item replace block -150 95 -339 container.16 with lava_bucket 1
cmd item replace block -150 95 -339 container.17 with lava_bucket 1
cmd item replace block -150 95 -339 container.18 with lava_bucket 1
cmd item replace block -150 95 -339 container.19 with lava_bucket 1
cmd item replace block -150 95 -339 container.20 with lava_bucket 1
cmd item replace block -150 95 -339 container.21 with lava_bucket 1
cmd item replace block -150 95 -339 container.22 with lava_bucket 1
cmd item replace block -150 95 -339 container.23 with lava_bucket 1

# trident box
cmd setblock -150 95 -340 air
cmd setblock -150 95 -340 'cyan_shulker_box{CustomName:"Tridents"}'
cmd item replace block -150 95 -340 container.0 with 'trident[enchantments={impaling:5,unbreaking:3,mending:1}]' 1
cmd item replace block -150 95 -340 container.1 with 'trident[enchantments={impaling:5,unbreaking:3,mending:1}]' 1
cmd item replace block -150 95 -340 container.2 with 'trident[enchantments={impaling:5,unbreaking:3,mending:1}]' 1
cmd item replace block -150 95 -340 container.3 with 'trident[enchantments={impaling:5,unbreaking:3,mending:1}]' 1
cmd forceload remove -150 -340 -150 -338
cmd say Farm materials placed at -150 95 -338 to -340
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
