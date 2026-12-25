#!/bin/bash

# Quiet above 20%. At 20% or below it becomes an outlined red stamp,
# at 10% or below a filled one, unless charging.

source "$CONFIG_DIR/colors.sh"

BATT=$(pmset -g batt)
PERCENT=$(printf '%s' "$BATT" | grep -Eo '[0-9]+%' | head -1 | tr -d '%')
[ -z "$PERCENT" ] && { sketchybar --set "$NAME" drawing=off; exit 0; }

if printf '%s' "$BATT" | grep -q 'AC Power'; then
  PREFIX="CHG"
  CHARGING=1
else
  PREFIX="BATT"
  CHARGING=0
fi

if [ $CHARGING -eq 0 ] && [ "$PERCENT" -le 10 ]; then
  STYLE=(background.drawing=on background.color=$LOVE background.border_color=$LOVE label.color=$BASE)
elif [ $CHARGING -eq 0 ] && [ "$PERCENT" -le 20 ]; then
  STYLE=(background.drawing=on background.color=$TRANSPARENT background.border_color=$LOVE label.color=$LOVE)
else
  STYLE=(background.drawing=off label.color=$SUBTLE)
fi

sketchybar $SNAP --set "$NAME" drawing=on label="$PREFIX $PERCENT%" "${STYLE[@]}"
