#!/bin/bash

# macOS redacts the SSID without location access, so this reports link state.
source "$CONFIG_DIR/colors.sh"

if ipconfig getifaddr en0 >/dev/null 2>&1; then
  sketchybar --set "$NAME" label="WIFI" label.color=$SUBTLE slider.percentage=100
else
  sketchybar --set "$NAME" label="NO WIFI" label.color=$LOVE slider.percentage=0
fi
