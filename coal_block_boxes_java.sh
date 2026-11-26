#!/usr/bin/env bash
# Places 8 black shulker boxes full of coal blocks from -126 96 -263 to -112 96 -263
# Run on the Docker host:
#   bash coal_block_boxes_java.sh            (first box at -126 96 -263)
#   bash coal_block_boxes_java.sh X Y Z      (first box at X Y Z, the rest move with it)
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
# coal box 1 at -126 96 -263
cmd setblock $X $Y $Z air
cmd setblock $X $Y $Z black_shulker_box
cmd item replace block $X $Y $Z container.0 with coal_block 64
cmd item replace block $X $Y $Z container.1 with coal_block 64
cmd item replace block $X $Y $Z container.2 with coal_block 64
cmd item replace block $X $Y $Z container.3 with coal_block 64
cmd item replace block $X $Y $Z container.4 with coal_block 64
cmd item replace block $X $Y $Z container.5 with coal_block 64
cmd item replace block $X $Y $Z container.6 with coal_block 64
cmd item replace block $X $Y $Z container.7 with coal_block 64
cmd item replace block $X $Y $Z container.8 with coal_block 64
cmd item replace block $X $Y $Z container.9 with coal_block 64
cmd item replace block $X $Y $Z container.10 with coal_block 64
cmd item replace block $X $Y $Z container.11 with coal_block 64
cmd item replace block $X $Y $Z container.12 with coal_block 64
cmd item replace block $X $Y $Z container.13 with coal_block 64
cmd item replace block $X $Y $Z container.14 with coal_block 64
cmd item replace block $X $Y $Z container.15 with coal_block 64
cmd item replace block $X $Y $Z container.16 with coal_block 64
cmd item replace block $X $Y $Z container.17 with coal_block 64
cmd item replace block $X $Y $Z container.18 with coal_block 64
cmd item replace block $X $Y $Z container.19 with coal_block 64
cmd item replace block $X $Y $Z container.20 with coal_block 64
cmd item replace block $X $Y $Z container.21 with coal_block 64
cmd item replace block $X $Y $Z container.22 with coal_block 64
cmd item replace block $X $Y $Z container.23 with coal_block 64
cmd item replace block $X $Y $Z container.24 with coal_block 64
cmd item replace block $X $Y $Z container.25 with coal_block 64
cmd item replace block $X $Y $Z container.26 with coal_block 64
# coal box 2 at -124 96 -263
cmd setblock $((X+2)) $Y $Z air
cmd setblock $((X+2)) $Y $Z black_shulker_box
cmd item replace block $((X+2)) $Y $Z container.0 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.1 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.2 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.3 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.4 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.5 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.6 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.7 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.8 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.9 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.10 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.11 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.12 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.13 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.14 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.15 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.16 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.17 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.18 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.19 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.20 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.21 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.22 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.23 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.24 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.25 with coal_block 64
cmd item replace block $((X+2)) $Y $Z container.26 with coal_block 64
# coal box 3 at -122 96 -263
cmd setblock $((X+4)) $Y $Z air
cmd setblock $((X+4)) $Y $Z black_shulker_box
cmd item replace block $((X+4)) $Y $Z container.0 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.1 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.2 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.3 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.4 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.5 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.6 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.7 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.8 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.9 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.10 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.11 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.12 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.13 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.14 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.15 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.16 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.17 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.18 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.19 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.20 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.21 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.22 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.23 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.24 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.25 with coal_block 64
cmd item replace block $((X+4)) $Y $Z container.26 with coal_block 64
# coal box 4 at -120 96 -263
cmd setblock $((X+6)) $Y $Z air
cmd setblock $((X+6)) $Y $Z black_shulker_box
cmd item replace block $((X+6)) $Y $Z container.0 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.1 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.2 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.3 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.4 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.5 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.6 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.7 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.8 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.9 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.10 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.11 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.12 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.13 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.14 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.15 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.16 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.17 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.18 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.19 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.20 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.21 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.22 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.23 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.24 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.25 with coal_block 64
cmd item replace block $((X+6)) $Y $Z container.26 with coal_block 64
# coal box 5 at -118 96 -263
cmd setblock $((X+8)) $Y $Z air
cmd setblock $((X+8)) $Y $Z black_shulker_box
cmd item replace block $((X+8)) $Y $Z container.0 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.1 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.2 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.3 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.4 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.5 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.6 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.7 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.8 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.9 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.10 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.11 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.12 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.13 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.14 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.15 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.16 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.17 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.18 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.19 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.20 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.21 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.22 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.23 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.24 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.25 with coal_block 64
cmd item replace block $((X+8)) $Y $Z container.26 with coal_block 64
# coal box 6 at -116 96 -263
cmd setblock $((X+10)) $Y $Z air
cmd setblock $((X+10)) $Y $Z black_shulker_box
cmd item replace block $((X+10)) $Y $Z container.0 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.1 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.2 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.3 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.4 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.5 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.6 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.7 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.8 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.9 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.10 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.11 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.12 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.13 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.14 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.15 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.16 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.17 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.18 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.19 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.20 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.21 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.22 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.23 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.24 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.25 with coal_block 64
cmd item replace block $((X+10)) $Y $Z container.26 with coal_block 64
# coal box 7 at -114 96 -263
cmd setblock $((X+12)) $Y $Z air
cmd setblock $((X+12)) $Y $Z black_shulker_box
cmd item replace block $((X+12)) $Y $Z container.0 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.1 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.2 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.3 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.4 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.5 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.6 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.7 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.8 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.9 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.10 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.11 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.12 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.13 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.14 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.15 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.16 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.17 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.18 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.19 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.20 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.21 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.22 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.23 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.24 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.25 with coal_block 64
cmd item replace block $((X+12)) $Y $Z container.26 with coal_block 64
# coal box 8 at -112 96 -263
cmd setblock $((X+14)) $Y $Z air
cmd setblock $((X+14)) $Y $Z black_shulker_box
cmd item replace block $((X+14)) $Y $Z container.0 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.1 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.2 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.3 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.4 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.5 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.6 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.7 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.8 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.9 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.10 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.11 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.12 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.13 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.14 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.15 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.16 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.17 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.18 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.19 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.20 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.21 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.22 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.23 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.24 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.25 with coal_block 64
cmd item replace block $((X+14)) $Y $Z container.26 with coal_block 64
cmd forceload remove $X $Z $((X+14)) $Z
cmd say 8 coal block shulker boxes placed - break them to pick up
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
