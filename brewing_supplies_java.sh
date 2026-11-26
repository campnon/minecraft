#!/usr/bin/env bash
# Places a magenta "Brewing Supplies" shulker box with everything needed to brew every potion:
# brewing stands, fuel, nether wart, bottles, water, every potion ingredient, plus redstone/glowstone
# (longer/stronger), gunpowder (splash) and dragon's breath (lingering).
# Run on the Docker host:   bash brewing_supplies_java.sh X Y Z
set -euo pipefail
C="${C:-minecraft-mc-1}"
[ $# -eq 3 ] || { echo "Usage: bash $0 X Y Z   (where the shulker box goes)"; exit 1; }
X="$1"; Y="$2"; Z="$3"
FAILS=0
# Sends one command over RCON and prints it only if Minecraft reports a problem
cmd(){
  local out; out=$(docker exec "$C" rcon-cli "$*" 2>&1) || true
  if printf '%s' "$out" | grep -qiE 'unknown|incorrect|expected|invalid|not a container|not loaded|outside|too many|can.t|cannot|error|fail|not found|<--'; then
    echo "  ! $* -> $out"; FAILS=$((FAILS + 1))
  fi
}
ITEMS=(
  "brewing_stand 4"            # 0  stands
  "blaze_powder 64"            # 1  fuel + Strength
  "nether_wart 64"             # 2  makes Awkward Potion (base for almost everything)
  "glass_bottle 64"            # 3  bottles
  "glass_bottle 64"            # 4
  "glass_bottle 64"            # 5
  "water_bucket 1"             # 6  two buckets = endless water source
  "water_bucket 1"             # 7
  "redstone 64"                # 8  longer duration
  "glowstone_dust 64"          # 9  stronger (level II)
  "gunpowder 64"               # 10 splash potions
  "dragon_breath 16"           # 11 lingering potions
  "fermented_spider_eye 32"    # 12 Weakness + turns potions into Harming/Invisibility/Slowness
  "sugar 16"                   # 13 Swiftness
  "rabbit_foot 16"             # 14 Leaping
  "glistering_melon_slice 16"  # 15 Healing
  "spider_eye 16"              # 16 Poison
  "ghast_tear 16"              # 17 Regeneration
  "magma_cream 16"             # 18 Fire Resistance
  "pufferfish 16"              # 19 Water Breathing
  "golden_carrot 16"           # 20 Night Vision
  "phantom_membrane 16"        # 21 Slow Falling
  "turtle_helmet 1"            # 22 Turtle Master
  "breeze_rod 16"              # 23 Wind Charged
  "cobweb 16"                  # 24 Weaving
  "slime_block 16"             # 25 Oozing
  "stone 16"                   # 26 Infested
)
cmd "forceload add $X $Z $X $Z"
sleep 3
cmd "setblock $X $Y $Z air"
cmd "setblock $X $Y $Z magenta_shulker_box{CustomName:\"Brewing Supplies\"}"
for i in "${!ITEMS[@]}"; do
  cmd "item replace block $X $Y $Z container.$i with ${ITEMS[$i]}"
done
cmd "forceload remove $X $Z $X $Z"
cmd "say Brewing Supplies shulker box placed at $X $Y $Z"
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
