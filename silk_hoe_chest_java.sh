#!/usr/bin/env bash
# Places a chest at -138 97 -253 with a netherite hoe: Efficiency V, Silk Touch, Unbreaking III, Mending.
# Run on the Docker host:
#   bash silk_hoe_chest_java.sh            (places at -138 97 -253)
#   bash silk_hoe_chest_java.sh X Y Z      (places wherever you choose)
set -euo pipefail
C="${C:-minecraft-mc-1}"
X="${1:--138}"; Y="${2:-97}"; Z="${3:--253}"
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
cmd setblock $X $Y $Z chest
cmd item replace block $X $Y $Z container.0 with 'netherite_hoe[enchantments={efficiency:5,silk_touch:1,unbreaking:3,mending:1}]' 1
cmd forceload remove $X $Z $X $Z
cmd say Silk Touch hoe chest placed at $X $Y $Z
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
