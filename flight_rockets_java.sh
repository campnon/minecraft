#!/usr/bin/env bash
# Places a light blue "Flight Rockets" shulker box: 27 stacks of Flight Duration 3 rockets (no explosion).
# Run on the Docker host:
#   bash flight_rockets_java.sh            (places at -786 70 -1960)
#   bash flight_rockets_java.sh X Y Z      (places wherever you choose)
set -euo pipefail
C="${C:-minecraft-mc-1}"
X="${1:--786}"; Y="${2:-70}"; Z="${3:--1960}"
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
cmd setblock $X $Y $Z 'light_blue_shulker_box{CustomName:"Flight Rockets"}'
cmd item replace block $X $Y $Z container.0 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.1 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.2 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.3 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.4 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.5 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.6 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.7 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.8 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.9 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.10 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.11 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.12 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.13 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.14 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.15 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.16 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.17 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.18 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.19 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.20 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.21 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.22 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.23 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.24 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.25 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd item replace block $X $Y $Z container.26 with 'firework_rocket[fireworks={flight_duration:3}]' 64
cmd forceload remove $X $Z $X $Z
cmd say Flight Rockets shulker box placed at $X $Y $Z
if [ "$FAILS" -eq 0 ]; then echo "Done - no errors."; else echo "Done, but $FAILS command(s) failed (shown above)."; fi
