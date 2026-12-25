#!/bin/bash

# Toggle the clock popup, filling it with today's remaining events.
ROWS=$1

if [ "$(sketchybar --query clock | jq -r '.popup.drawing')" = "on" ]; then
  sketchybar --set clock popup.drawing=off
  exit 0
fi

source "$CONFIG_DIR/colors.sh"

events=$(icalBuddy -n -nc -ea -npn -b '' -iep title,datetime -po datetime,title \
                   -nrd -df '' -tf '%H:%M' -ps '|\t|' -li "$ROWS" eventsToday 2>/dev/null)

args=()
i=0
while IFS=$'\t' read -r when title; do
  [ -z "$title" ] && continue
  time=$(printf '%s' "$when" | grep -Eo '[0-9]{2}:[0-9]{2}' | head -1)
  args+=(--set clock.agenda.$i icon="$time" icon.drawing=on label="$title" drawing=on)
  i=$((i + 1))
done <<< "$events"

if [ $i -eq 0 ]; then
  args+=(--set clock.agenda.0 icon.drawing=off label="Nothing else today" drawing=on)
  i=1
fi
for ((; i < ROWS; i++)); do
  args+=(--set clock.agenda.$i drawing=off)
done

sketchybar "${args[@]}" --set clock popup.drawing=on
