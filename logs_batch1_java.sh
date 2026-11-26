#!/usr/bin/env bash
# Logs batch 1: 8 full shulker boxes from -126 96 -263 to -112 96 -263
# Run on the Docker host:
#   bash logs_batch1_java.sh            (first box at -126 96 -263)
#   bash logs_batch1_java.sh X Y Z      (first box at X Y Z, the rest move with it)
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
cmd forceload add $X $Z $((X+14)) $Z
sleep 3
# oak_log box at -126 96 -263
cmd setblock $X $Y $Z air
cmd setblock $X $Y $Z yellow_shulker_box
cmd item replace block $X $Y $Z container.0 with oak_log 64
cmd item replace block $X $Y $Z container.1 with oak_log 64
cmd item replace block $X $Y $Z container.2 with oak_log 64
cmd item replace block $X $Y $Z container.3 with oak_log 64
cmd item replace block $X $Y $Z container.4 with oak_log 64
cmd item replace block $X $Y $Z container.5 with oak_log 64
cmd item replace block $X $Y $Z container.6 with oak_log 64
cmd item replace block $X $Y $Z container.7 with oak_log 64
cmd item replace block $X $Y $Z container.8 with oak_log 64
cmd item replace block $X $Y $Z container.9 with oak_log 64
cmd item replace block $X $Y $Z container.10 with oak_log 64
cmd item replace block $X $Y $Z container.11 with oak_log 64
cmd item replace block $X $Y $Z container.12 with oak_log 64
cmd item replace block $X $Y $Z container.13 with oak_log 64
cmd item replace block $X $Y $Z container.14 with oak_log 64
cmd item replace block $X $Y $Z container.15 with oak_log 64
cmd item replace block $X $Y $Z container.16 with oak_log 64
cmd item replace block $X $Y $Z container.17 with oak_log 64
cmd item replace block $X $Y $Z container.18 with oak_log 64
cmd item replace block $X $Y $Z container.19 with oak_log 64
cmd item replace block $X $Y $Z container.20 with oak_log 64
cmd item replace block $X $Y $Z container.21 with oak_log 64
cmd item replace block $X $Y $Z container.22 with oak_log 64
cmd item replace block $X $Y $Z container.23 with oak_log 64
cmd item replace block $X $Y $Z container.24 with oak_log 64
cmd item replace block $X $Y $Z container.25 with oak_log 64
cmd item replace block $X $Y $Z container.26 with oak_log 64
# oak_log box at -124 96 -263
cmd setblock $((X+2)) $Y $Z air
cmd setblock $((X+2)) $Y $Z yellow_shulker_box
cmd item replace block $((X+2)) $Y $Z container.0 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.1 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.2 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.3 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.4 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.5 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.6 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.7 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.8 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.9 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.10 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.11 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.12 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.13 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.14 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.15 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.16 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.17 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.18 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.19 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.20 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.21 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.22 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.23 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.24 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.25 with oak_log 64
cmd item replace block $((X+2)) $Y $Z container.26 with oak_log 64
# dark_oak_log box at -122 96 -263
cmd setblock $((X+4)) $Y $Z air
cmd setblock $((X+4)) $Y $Z black_shulker_box
cmd item replace block $((X+4)) $Y $Z container.0 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.1 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.2 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.3 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.4 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.5 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.6 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.7 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.8 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.9 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.10 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.11 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.12 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.13 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.14 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.15 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.16 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.17 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.18 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.19 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.20 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.21 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.22 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.23 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.24 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.25 with dark_oak_log 64
cmd item replace block $((X+4)) $Y $Z container.26 with dark_oak_log 64
# dark_oak_log box at -120 96 -263
cmd setblock $((X+6)) $Y $Z air
cmd setblock $((X+6)) $Y $Z black_shulker_box
cmd item replace block $((X+6)) $Y $Z container.0 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.1 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.2 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.3 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.4 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.5 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.6 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.7 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.8 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.9 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.10 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.11 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.12 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.13 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.14 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.15 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.16 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.17 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.18 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.19 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.20 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.21 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.22 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.23 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.24 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.25 with dark_oak_log 64
cmd item replace block $((X+6)) $Y $Z container.26 with dark_oak_log 64
# spruce_log box at -118 96 -263
cmd setblock $((X+8)) $Y $Z air
cmd setblock $((X+8)) $Y $Z brown_shulker_box
cmd item replace block $((X+8)) $Y $Z container.0 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.1 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.2 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.3 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.4 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.5 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.6 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.7 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.8 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.9 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.10 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.11 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.12 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.13 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.14 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.15 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.16 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.17 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.18 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.19 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.20 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.21 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.22 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.23 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.24 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.25 with spruce_log 64
cmd item replace block $((X+8)) $Y $Z container.26 with spruce_log 64
# spruce_log box at -116 96 -263
cmd setblock $((X+10)) $Y $Z air
cmd setblock $((X+10)) $Y $Z brown_shulker_box
cmd item replace block $((X+10)) $Y $Z container.0 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.1 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.2 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.3 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.4 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.5 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.6 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.7 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.8 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.9 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.10 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.11 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.12 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.13 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.14 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.15 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.16 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.17 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.18 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.19 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.20 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.21 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.22 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.23 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.24 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.25 with spruce_log 64
cmd item replace block $((X+10)) $Y $Z container.26 with spruce_log 64
# jungle_log box at -114 96 -263
cmd setblock $((X+12)) $Y $Z air
cmd setblock $((X+12)) $Y $Z lime_shulker_box
cmd item replace block $((X+12)) $Y $Z container.0 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.1 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.2 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.3 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.4 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.5 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.6 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.7 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.8 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.9 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.10 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.11 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.12 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.13 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.14 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.15 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.16 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.17 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.18 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.19 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.20 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.21 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.22 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.23 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.24 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.25 with jungle_log 64
cmd item replace block $((X+12)) $Y $Z container.26 with jungle_log 64
# jungle_log box at -112 96 -263
cmd setblock $((X+14)) $Y $Z air
cmd setblock $((X+14)) $Y $Z lime_shulker_box
cmd item replace block $((X+14)) $Y $Z container.0 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.1 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.2 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.3 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.4 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.5 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.6 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.7 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.8 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.9 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.10 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.11 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.12 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.13 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.14 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.15 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.16 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.17 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.18 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.19 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.20 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.21 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.22 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.23 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.24 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.25 with jungle_log 64
cmd item replace block $((X+14)) $Y $Z container.26 with jungle_log 64
cmd forceload remove $X $Z $((X+14)) $Z
cmd say Log batch 1 placed: 8 shulker boxes - break them to pick up
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
