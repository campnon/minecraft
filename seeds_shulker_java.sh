#!/usr/bin/env bash
# Places a red shulker box with 2 stacks of every seed/plantable at -126 96 -263
# Run on the Docker host:
#   bash seeds_shulker_java.sh            (first box at -126 96 -263)
#   bash seeds_shulker_java.sh X Y Z      (first box at X Y Z, the rest move with it)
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
cmd forceload add $X $Z $X $Z
sleep 3
cmd setblock $X $Y $Z air
cmd setblock $X $Y $Z red_shulker_box
cmd item replace block $X $Y $Z container.0 with wheat_seeds 64
cmd item replace block $X $Y $Z container.1 with wheat_seeds 64
cmd item replace block $X $Y $Z container.2 with beetroot_seeds 64
cmd item replace block $X $Y $Z container.3 with beetroot_seeds 64
cmd item replace block $X $Y $Z container.4 with melon_seeds 64
cmd item replace block $X $Y $Z container.5 with melon_seeds 64
cmd item replace block $X $Y $Z container.6 with pumpkin_seeds 64
cmd item replace block $X $Y $Z container.7 with pumpkin_seeds 64
cmd item replace block $X $Y $Z container.8 with torchflower_seeds 64
cmd item replace block $X $Y $Z container.9 with torchflower_seeds 64
cmd item replace block $X $Y $Z container.10 with pitcher_pod 64
cmd item replace block $X $Y $Z container.11 with pitcher_pod 64
cmd item replace block $X $Y $Z container.12 with carrot 64
cmd item replace block $X $Y $Z container.13 with carrot 64
cmd item replace block $X $Y $Z container.14 with potato 64
cmd item replace block $X $Y $Z container.15 with potato 64
cmd item replace block $X $Y $Z container.16 with nether_wart 64
cmd item replace block $X $Y $Z container.17 with nether_wart 64
cmd item replace block $X $Y $Z container.18 with cocoa_beans 64
cmd item replace block $X $Y $Z container.19 with cocoa_beans 64
cmd item replace block $X $Y $Z container.20 with sweet_berries 64
cmd item replace block $X $Y $Z container.21 with sweet_berries 64
cmd forceload remove $X $Z $X $Z
cmd say Seed shulker placed at $X $Y $Z - break it to pick up
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
