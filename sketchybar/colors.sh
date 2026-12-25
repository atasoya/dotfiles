#!/bin/bash

### Rosé Pine (main) palette: https://rosepinetheme.com/palette

export BASE=0xff191724      # Bar ground, text on filled pills
export OVERLAY=0xff26233a   # Occupied workspace pill
export HL_HIGH=0xff524f67   # Borders, empty part of a level slider
export SUBTLE=0xff908caa    # Secondary text
export TEXT=0xffe0def4      # Primary text
export LOVE=0xffeb6f92      # Urgent: low battery, no wifi, high load
export GOLD=0xfff6c177      # Warnings, workspace labels, popup border
export ROSE=0xffebbcba      # Focused workspace pill
export IRIS=0xffc4a7e7      # Upcoming calendar events
export TRANSPARENT=0x00000000

### Type: one family, two sizes
export FONT_PRIMARY="American Typewriter:Bold:13.0"
export FONT_SECONDARY="American Typewriter:Semibold:11.0"
export FONT_APPS="sketchybar-app-font:Regular:15.0"

### Motion: short two-step snaps, no slow easing
export SNAP="--animate linear 6"
