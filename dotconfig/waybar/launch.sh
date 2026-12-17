#!/usr/bin/env bash

# Terminate already running bar instances
killall waybar 2>/dev/null

# Wait until the processes have been shut down
while pgrep -u $UID -x waybar >/dev/null; do sleep 1; done

# Launch the bar
echo "---" | tee -a /tmp/mywaybar.log
waybar >> /tmp/mywaybar.log 2>&1 & disown
echo "Bar launched..."
