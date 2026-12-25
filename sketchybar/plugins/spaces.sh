#!/bin/bash

# Redraw every workspace slip.
#   empty    bare frame at half ink
#   filed    manila slip in a brass frame, ink numeral, app icons
#   focused  the pulled card: taller, brightest manila, no frame

source "$CONFIG_DIR/colors.sh"

FOCUSED="${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused 2>/dev/null)}"
WINDOWS=$(aerospace list-windows --all --format '%{workspace}|%{app-name}' 2>/dev/null)

args=()    # colours, animated
labels=()  # icons, set at once: an interrupted animation leaves label.width stuck
for sid in $(aerospace list-workspaces --all 2>/dev/null); do
  icons=""
  while IFS= read -r app; do
    [ -n "$app" ] && icons+="$("$CONFIG_DIR/plugins/icon_map.sh" "$app")"
  done < <(printf '%s\n' "$WINDOWS" | awk -F'|' -v s="$sid" '$1 == s { print $2 }' | sort -u)

  if [ "$sid" = "$FOCUSED" ]; then
    args+=(--set space.$sid background.color=$ROSE background.border_color=$ROSE
           background.height=30 icon.color=$BASE label.color=$BASE)
  elif [ -n "$icons" ]; then
    args+=(--set space.$sid background.color=$OVERLAY background.border_color=$HL_HIGH
           background.height=24 icon.color=$TEXT label.color=$TEXT)
  else
    args+=(--set space.$sid background.color=$TRANSPARENT background.border_color=$HL_HIGH
           background.height=24 icon.color=$SUBTLE)
  fi

  if [ -n "$icons" ]; then
    labels+=(--set space.$sid label="$icons" label.width=dynamic label.drawing=on icon.padding_right=6)
  else
    labels+=(--set space.$sid label.drawing=off icon.padding_right=8)
  fi
done

sketchybar "${labels[@]}"
sketchybar $SNAP "${args[@]}"
