#!/usr/bin/env bash
# Places a purple "Best Gear" shulker box of max-enchanted netherite gear at -788 70 -1960.
# Run on the Docker host:
#   bash best_gear_java.sh            (places at -788 70 -1960)
#   bash best_gear_java.sh X Y Z      (places wherever you choose)
set -euo pipefail
C="${C:-minecraft-mc-1}"
X="${1:--788}"; Y="${2:-70}"; Z="${3:--1960}"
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
cmd setblock $X $Y $Z 'purple_shulker_box{CustomName:"Best Gear"}'
cmd item replace block $X $Y $Z container.0 with 'netherite_helmet[enchantments={protection:4,respiration:3,aqua_affinity:1,unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.1 with 'netherite_chestplate[enchantments={protection:4,unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.2 with 'netherite_leggings[enchantments={protection:4,swift_sneak:3,unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.3 with 'netherite_boots[enchantments={protection:4,feather_falling:4,depth_strider:3,soul_speed:3,unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.4 with 'netherite_sword[enchantments={sharpness:5,looting:3,fire_aspect:2,unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.5 with 'netherite_axe[enchantments={sharpness:5,efficiency:5,unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.6 with 'netherite_pickaxe[enchantments={efficiency:5,fortune:3,unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.7 with 'netherite_pickaxe[enchantments={efficiency:5,silk_touch:1,unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.8 with 'netherite_shovel[enchantments={efficiency:5,unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.9 with 'netherite_hoe[enchantments={efficiency:5,fortune:3,unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.10 with 'mace[enchantments={density:5,wind_burst:3,fire_aspect:2,unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.11 with 'trident[enchantments={loyalty:3,channeling:1,impaling:5,unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.12 with 'bow[enchantments={power:5,punch:2,flame:1,infinity:1,unbreaking:3}]' 1
cmd item replace block $X $Y $Z container.13 with arrow 64
cmd item replace block $X $Y $Z container.14 with 'crossbow[enchantments={quick_charge:3,multishot:1,unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.15 with 'shield[enchantments={unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.16 with 'elytra[enchantments={unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.17 with 'fishing_rod[enchantments={luck_of_the_sea:3,lure:3,unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.18 with 'shears[enchantments={efficiency:5,unbreaking:3,mending:1}]' 1
cmd item replace block $X $Y $Z container.19 with 'flint_and_steel[enchantments={unbreaking:3,mending:1}]' 1
cmd forceload remove $X $Z $X $Z
cmd say Best Gear shulker box placed at $X $Y $Z
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
