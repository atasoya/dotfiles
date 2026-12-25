#!/bin/bash

# One slip per AeroSpace workspace. A single observer redraws every slip,
# so there is one aerospace query per event instead of one per workspace.

sketchybar --add event aerospace_workspace_change

WORKSPACES=$(aerospace list-workspaces --all 2>/dev/null)
[ -z "$WORKSPACES" ] && WORKSPACES="1 2 3 4 5 6"

for sid in $WORKSPACES; do
  sketchybar --add item space.$sid left \
             --set space.$sid icon="$sid" \
                              icon.padding_left=8 \
                              icon.padding_right=6 \
                              label.font="$FONT_APPS" \
                              label.padding_left=0 \
                              label.padding_right=8 \
                              icon.y_offset=1 \
                              label.y_offset=1 \
                              background.drawing=on \
                              background.color=$TRANSPARENT \
                              background.border_color=$GOLD \
                              icon.color=$GOLD \
                              padding_left=3 \
                              padding_right=3 \
                              click_script="aerospace workspace $sid"
done

sketchybar --add item spaces.observer left \
           --set spaces.observer drawing=off \
                                 updates=on \
                                 script="$PLUGIN_DIR/spaces.sh" \
           --subscribe spaces.observer aerospace_workspace_change \
                                       front_app_switched \
                                       space_windows_change \
                                       system_woke
