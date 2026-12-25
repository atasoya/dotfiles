#!/bin/bash

# Updates both cpu and mem. Dim at normal load, full ink above 70%, red above 90%.
source "$CONFIG_DIR/colors.sh"

CORES=$(sysctl -n hw.ncpu)
CPU=$(ps -A -o %cpu= | awk -v n="$CORES" '{ s += $1 } END { v = int(s / n); print (v > 100 ? 100 : v) }')
MEM=$(memory_pressure -Q 2>/dev/null | awk -F': ' '/free percentage/ { print 100 - int($2) }')

tone() {
  if [ "$1" -gt 90 ]; then echo $LOVE
  elif [ "$1" -gt 70 ]; then echo $GOLD
  else echo $SUBTLE
  fi
}

args=()
CPU_COLOR=$(tone "$CPU")
args+=(--set cpu label="CPU $CPU" slider.percentage="$CPU" label.color=$CPU_COLOR slider.highlight_color=$CPU_COLOR)
if [ -n "$MEM" ]; then
  MEM_COLOR=$(tone "$MEM")
  args+=(--set mem label="MEM $MEM" slider.percentage="$MEM" label.color=$MEM_COLOR slider.highlight_color=$MEM_COLOR)
fi

sketchybar $SNAP "${args[@]}"
