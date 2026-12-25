#!/bin/bash

# Clock; click for today's agenda. Popup rows are created once and filled
# on open, so nothing is added or removed per click.

AGENDA_ROWS=6

sketchybar --add item clock right \
           --set clock icon.drawing=off \
                       label.color=$TEXT \
                       padding_right=0 \
                       popup.align=right \
                       update_freq=10 \
                       script="$PLUGIN_DIR/clock.sh" \
                       click_script="$PLUGIN_DIR/agenda.sh $AGENDA_ROWS" \
           --subscribe clock system_woke mouse.exited.global

for i in $(seq 0 $((AGENDA_ROWS - 1))); do
  sketchybar --add item clock.agenda.$i popup.clock \
             --set clock.agenda.$i icon.font="$FONT_SECONDARY" \
                                   icon.color=$IRIS \
                                   icon.width=48 \
                                   label.font="$FONT_SECONDARY" \
                                   padding_left=8 \
                                   padding_right=12 \
                                   drawing=off \
                                   click_script="open -a Calendar; sketchybar --set clock popup.drawing=off"
done
