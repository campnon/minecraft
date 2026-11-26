#!/usr/bin/env bash
# Clears a box with drops, then floods it with water so any lava touching it hardens, then removes the water.
# Usage (on the Docker host):
#   bash clear_with_lava_fix_java.sh X1 Y1 Z1 X2 Y2 Z2
#   e.g. bash clear_with_lava_fix_java.sh 61 92 -95 84 100 -100
set -euo pipefail
C="${C:-minecraft-mc-1}"
[ $# -eq 6 ] || { echo "Usage: bash $0 X1 Y1 Z1 X2 Y2 Z2"; exit 1; }
A="$1 $2 $3 $4 $5 $6"
FAILS=0
# Sends one command over RCON and prints it only if Minecraft reports a problem
cmd(){
  local out; out=$(docker exec "$C" rcon-cli "$*" 2>&1) || true
  if printf '%s' "$out" | grep -qiE 'unknown|incorrect|expected|invalid|not a container|not loaded|outside|too many|can.t|cannot|error|fail|not found|<--'; then
    echo "  ! $* -> $out"; FAILS=$((FAILS + 1))
  fi
}

echo "1. Breaking blocks (they drop as items)..."
cmd fill $A air destroy
sleep 1

echo "2. Flooding with water so lava hardens into obsidian/cobblestone..."
cmd fill $A water replace air
cmd fill $A water replace lava
sleep 4

echo "3. Removing the water..."
cmd fill $A air replace water

cmd say Area cleared and lava sealed
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
