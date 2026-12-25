#!/bin/bash

source "$CONFIG_DIR/colors.sh"
export LC_ALL=en_US.UTF-8

# Shorten to $2 characters at a word boundary, ending in an ellipsis.
fit() {
  local text=$1 max=$2
  if [ ${#text} -le "$max" ]; then echo "$text"; return; fi
  text=${text:0:max-1}
  [[ "$text" == *" "* ]] && text=${text% *}
  # ASCII only: bash 3.2 mangles suffix patterns with multibyte characters
  while [[ "$text" == *" " || "$text" == *"-" ]]; do text=${text%?}; done
  echo "${text}…"
}

# Next timed event that has not started yet: "<YYYY-MM-DD> at <HH:MM> - <HH:MM>\t<title>"
NEXT=$(icalBuddy -n -nc -ea -nrd -npn -b '' -iep title,datetime -po datetime,title \
                 -df '%Y-%m-%d' -tf '%H:%M' -ps '|\t|' -li 1 eventsToday+1 2>/dev/null | head -1)

DAY=$(printf '%s' "$NEXT" | grep -Eo '[0-9]{4}-[0-9]{2}-[0-9]{2}' | head -1)
TIME=$(printf '%s' "$NEXT" | grep -Eo '[0-9]{2}:[0-9]{2}' | head -1)
TITLE=$(printf '%s' "$NEXT" | cut -sf2-)

hide() {
  sketchybar --set "$NAME" drawing=off --trigger media_refresh
  exit 0
}

[ -z "$DAY" ] || [ -z "$TIME" ] || [ -z "$TITLE" ] && hide

START=$(date -j -f '%Y-%m-%d %H:%M' "$DAY $TIME" +%s 2>/dev/null)
MINUTES=$(( (START - $(date +%s)) / 60 ))

[ -z "$START" ] || [ $MINUTES -gt 720 ] && hide

PREFIX=$([ $MINUTES -lt 0 ] && echo "NOW" || echo "DUE $TIME")
LABEL="$PREFIX · $(fit "$(printf '%s' "$TITLE" | tr '[:lower:]' '[:upper:]')" 8)"

if [ $MINUTES -le 10 ]; then
  STYLE=(background.color=$IRIS background.border_color=$IRIS label.color=$BASE)
else
  STYLE=(background.color=$TRANSPARENT background.border_color=$IRIS label.color=$IRIS)
fi

sketchybar $SNAP --set "$NAME" drawing=on label="$LABEL" "${STYLE[@]}" --trigger media_refresh
