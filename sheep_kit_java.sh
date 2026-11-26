#!/usr/bin/env bash
# Gives a player everything to stock the wool farm: 16 sheep spawn eggs, 2 of every dye
# (right-click a sheep with a dye to colour it), plus a few leads and some wheat to move them around.
# Run on the Docker host:
#   bash sheep_kit_java.sh               (gives to campnonet)
#   bash sheep_kit_java.sh OtherPlayer
set -euo pipefail
C="${C:-minecraft-mc-1}"
P="${1:-campnonet}"
FAILS=0
cmd(){
  local out; out=$(docker exec "$C" rcon-cli "$*" 2>&1) || true
  if printf '%s' "$out" | grep -qiE 'unknown|incorrect|expected|invalid|no player|not found|error|<--'; then
    echo "  ! $* -> $out"; FAILS=$((FAILS + 1))
  fi
}
cmd "give $P sheep_spawn_egg 16"
for c in white orange magenta light_blue yellow lime pink gray light_gray cyan purple blue brown green red black; do
  cmd "give $P ${c}_dye 2"
done
cmd "give $P lead 4"
cmd "give $P wheat 16"
if [ "$FAILS" -eq 0 ]; then echo "Done - gave $P the sheep kit."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
