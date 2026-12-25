#!/bin/bash

# Show the playing track; hide when nothing plays. Click toggles play/pause.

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

playing_app() {
  for app in Spotify Music; do
    if pgrep -xq "$app" && [ "$(osascript -e "tell application \"$app\" to player state as string" 2>/dev/null)" = "playing" ]; then
      echo "$app"
      return
    fi
  done
}

APP=$(playing_app)

if [ "$1" = "toggle" ]; then
  for app in ${APP:-Spotify Music}; do
    pgrep -xq "$app" && osascript -e "tell application \"$app\" to playpause" && break
  done
  exit 0
fi

if [ -z "$APP" ]; then
  sketchybar --set "$NAME" drawing=off
  exit 0
fi

TRACK=$(osascript -e "tell application \"$APP\" to name of current track" 2>/dev/null)
ICON=$("$CONFIG_DIR/plugins/icon_map.sh" "$APP")
if [ "$(sketchybar --query calendar | jq -r '.geometry.drawing')" = "on" ]; then
  sketchybar --set "$NAME" drawing=off
else
  sketchybar --set "$NAME" drawing=on icon="$ICON" label="$(fit "$TRACK" 18)"
fi
