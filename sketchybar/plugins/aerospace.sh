#!/usr/bin/env bash

source "$CONFIG_DIR/colors.sh"

# $1 = space id passed from sketchybar
# $FOCUSED_WORKSPACE = currently focused workspace from aerospace trigger
# $NAME = the sketchybar item name (e.g., space.1)

if [ "$1" = "$FOCUSED_WORKSPACE" ]; then
    sketchybar --animate tanh 10 --set "$NAME" icon.color=$YELLOW label.color=$YELLOW
else
    sketchybar --animate tanh 10 --set "$NAME" icon.color=$SUBTEXT0 label.color=$SUBTEXT0
fi
