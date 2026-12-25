#!/bin/bash

if [ "$SENDER" = "mouse.exited.global" ]; then
  sketchybar --set "$NAME" popup.drawing=off
  exit 0
fi

sketchybar --set "$NAME" label="$(date '+%H:%M %a %d %b' | tr '[:lower:]' '[:upper:]')"
