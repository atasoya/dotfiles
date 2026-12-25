#!/bin/bash

sketchybar --add item battery right \
           --set battery icon.drawing=off \
                         label.font="$FONT_SECONDARY" \
                         label.padding_left=7 \
                         label.padding_right=7 \
                         background.height=20 \
                         update_freq=120 \
                         script="$PLUGIN_DIR/battery.sh" \
           --subscribe battery system_woke power_source_change
