#!/bin/bash

# Next event as a violet DUE stamp. Hidden when nothing is due in the next
# 12 hours; filled violet within 10 minutes of the start.

sketchybar --add item calendar right \
           --set calendar icon.drawing=off \
                          label.font="$FONT_SECONDARY" \
                          label.color=$IRIS \
                          label.padding_left=7 \
                          label.padding_right=7 \
                          background.drawing=on \
                          background.height=20 \
                          background.color=$TRANSPARENT \
                          background.border_color=$IRIS \
                          padding_right=6 \
                          drawing=off \
                          updates=on \
                          update_freq=60 \
                          script="$PLUGIN_DIR/calendar.sh" \
                          click_script="open -a Calendar" \
           --subscribe calendar system_woke
