#!/usr/bin/env bash
# Logs batch 2: 8 full shulker boxes from -110 96 -263 to -96 96 -263
# Run on the Docker host:
#   bash logs_batch2_java.sh            (first box at -110 96 -263)
#   bash logs_batch2_java.sh X Y Z      (first box at X Y Z, the rest move with it)
C="${C:-minecraft-mc-1}"
[ $# -eq 0 ] || [ $# -eq 3 ] || { echo "Usage: bash $0 [X Y Z]"; exit 1; }
# X Y Z = where the first box goes; everything else keeps the same layout around it
X="${1:--110}"; Y="${2:-96}"; Z="${3:--263}"
FAILS=0
# Sends one command over RCON and prints it only if Minecraft reports a problem
cmd(){
  local out; out=$(docker exec "$C" rcon-cli "$*" 2>&1) || true
  if printf '%s' "$out" | grep -qiE 'unknown|incorrect|expected|invalid|not a container|not loaded|outside|too many|can.t|cannot|error|fail|not found|<--'; then
    echo "  ! $* -> $out"; FAILS=$((FAILS + 1))
  fi
}
cmd forceload add $X $Z $((X+14)) $Z
sleep 3
# acacia_log box at -110 96 -263
cmd setblock $X $Y $Z air
cmd setblock $X $Y $Z orange_shulker_box
cmd item replace block $X $Y $Z container.0 with acacia_log 64
cmd item replace block $X $Y $Z container.1 with acacia_log 64
cmd item replace block $X $Y $Z container.2 with acacia_log 64
cmd item replace block $X $Y $Z container.3 with acacia_log 64
cmd item replace block $X $Y $Z container.4 with acacia_log 64
cmd item replace block $X $Y $Z container.5 with acacia_log 64
cmd item replace block $X $Y $Z container.6 with acacia_log 64
cmd item replace block $X $Y $Z container.7 with acacia_log 64
cmd item replace block $X $Y $Z container.8 with acacia_log 64
cmd item replace block $X $Y $Z container.9 with acacia_log 64
cmd item replace block $X $Y $Z container.10 with acacia_log 64
cmd item replace block $X $Y $Z container.11 with acacia_log 64
cmd item replace block $X $Y $Z container.12 with acacia_log 64
cmd item replace block $X $Y $Z container.13 with acacia_log 64
cmd item replace block $X $Y $Z container.14 with acacia_log 64
cmd item replace block $X $Y $Z container.15 with acacia_log 64
cmd item replace block $X $Y $Z container.16 with acacia_log 64
cmd item replace block $X $Y $Z container.17 with acacia_log 64
cmd item replace block $X $Y $Z container.18 with acacia_log 64
cmd item replace block $X $Y $Z container.19 with acacia_log 64
cmd item replace block $X $Y $Z container.20 with acacia_log 64
cmd item replace block $X $Y $Z container.21 with acacia_log 64
cmd item replace block $X $Y $Z container.22 with acacia_log 64
cmd item replace block $X $Y $Z container.23 with acacia_log 64
cmd item replace block $X $Y $Z container.24 with acacia_log 64
cmd item replace block $X $Y $Z container.25 with acacia_log 64
cmd item replace block $X $Y $Z container.26 with acacia_log 64
# acacia_log box at -108 96 -263
cmd setblock $((X+2)) $Y $Z air
cmd setblock $((X+2)) $Y $Z orange_shulker_box
cmd item replace block $((X+2)) $Y $Z container.0 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.1 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.2 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.3 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.4 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.5 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.6 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.7 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.8 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.9 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.10 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.11 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.12 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.13 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.14 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.15 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.16 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.17 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.18 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.19 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.20 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.21 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.22 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.23 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.24 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.25 with acacia_log 64
cmd item replace block $((X+2)) $Y $Z container.26 with acacia_log 64
# mangrove_log box at -106 96 -263
cmd setblock $((X+4)) $Y $Z air
cmd setblock $((X+4)) $Y $Z red_shulker_box
cmd item replace block $((X+4)) $Y $Z container.0 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.1 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.2 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.3 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.4 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.5 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.6 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.7 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.8 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.9 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.10 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.11 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.12 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.13 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.14 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.15 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.16 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.17 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.18 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.19 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.20 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.21 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.22 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.23 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.24 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.25 with mangrove_log 64
cmd item replace block $((X+4)) $Y $Z container.26 with mangrove_log 64
# mangrove_log box at -104 96 -263
cmd setblock $((X+6)) $Y $Z air
cmd setblock $((X+6)) $Y $Z red_shulker_box
cmd item replace block $((X+6)) $Y $Z container.0 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.1 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.2 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.3 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.4 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.5 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.6 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.7 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.8 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.9 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.10 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.11 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.12 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.13 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.14 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.15 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.16 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.17 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.18 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.19 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.20 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.21 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.22 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.23 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.24 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.25 with mangrove_log 64
cmd item replace block $((X+6)) $Y $Z container.26 with mangrove_log 64
# cherry_log box at -102 96 -263
cmd setblock $((X+8)) $Y $Z air
cmd setblock $((X+8)) $Y $Z pink_shulker_box
cmd item replace block $((X+8)) $Y $Z container.0 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.1 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.2 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.3 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.4 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.5 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.6 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.7 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.8 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.9 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.10 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.11 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.12 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.13 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.14 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.15 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.16 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.17 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.18 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.19 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.20 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.21 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.22 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.23 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.24 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.25 with cherry_log 64
cmd item replace block $((X+8)) $Y $Z container.26 with cherry_log 64
# cherry_log box at -100 96 -263
cmd setblock $((X+10)) $Y $Z air
cmd setblock $((X+10)) $Y $Z pink_shulker_box
cmd item replace block $((X+10)) $Y $Z container.0 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.1 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.2 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.3 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.4 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.5 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.6 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.7 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.8 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.9 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.10 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.11 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.12 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.13 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.14 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.15 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.16 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.17 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.18 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.19 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.20 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.21 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.22 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.23 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.24 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.25 with cherry_log 64
cmd item replace block $((X+10)) $Y $Z container.26 with cherry_log 64
# pale_oak_log box at -98 96 -263
cmd setblock $((X+12)) $Y $Z air
cmd setblock $((X+12)) $Y $Z white_shulker_box
cmd item replace block $((X+12)) $Y $Z container.0 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.1 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.2 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.3 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.4 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.5 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.6 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.7 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.8 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.9 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.10 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.11 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.12 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.13 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.14 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.15 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.16 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.17 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.18 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.19 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.20 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.21 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.22 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.23 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.24 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.25 with pale_oak_log 64
cmd item replace block $((X+12)) $Y $Z container.26 with pale_oak_log 64
# pale_oak_log box at -96 96 -263
cmd setblock $((X+14)) $Y $Z air
cmd setblock $((X+14)) $Y $Z white_shulker_box
cmd item replace block $((X+14)) $Y $Z container.0 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.1 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.2 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.3 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.4 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.5 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.6 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.7 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.8 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.9 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.10 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.11 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.12 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.13 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.14 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.15 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.16 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.17 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.18 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.19 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.20 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.21 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.22 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.23 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.24 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.25 with pale_oak_log 64
cmd item replace block $((X+14)) $Y $Z container.26 with pale_oak_log 64
cmd forceload remove $X $Z $((X+14)) $Z
cmd say Log batch 2 placed: 8 shulker boxes - break them to pick up
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
