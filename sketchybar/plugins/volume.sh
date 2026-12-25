#!/bin/bash

source "$CONFIG_DIR/colors.sh"

if [ "$SENDER" = "mouse.clicked" ]; then
  osascript -e "set volume output volume $PERCENTAGE"
  exit 0
fi

SETTINGS=$(osascript -e 'get volume settings')
VOL=${INFO:-$(printf '%s' "$SETTINGS" | sed -E 's/.*output volume:([0-9]+).*/\1/')}
MUTED=$(printf '%s' "$SETTINGS" | grep -q 'output muted:true' && echo 1)

if [ -n "$MUTED" ] || [ "$VOL" -eq 0 ]; then
  sketchybar $SNAP --set "$NAME" label="MUTE" slider.percentage=0
else
  sketchybar $SNAP --set "$NAME" label="VOL $VOL" slider.percentage="$VOL"
fi
