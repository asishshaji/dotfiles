#!/usr/bin/env bash

killall -q polybar

while pgrep -x polybar >/dev/null; do sleep 1; done

for monitor in $(xrandr --query | grep " connected" | cut -d" " -f1); do
  echo "Launching Polybar on $monitor"
  MONITOR=$monitor polybar --reload main &
done

echo "Polybar launched on all monitors"
