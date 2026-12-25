#!/bin/bash

# Levels: a typewriter label over a 2pt underline whose length is the value.
# Added right to left: wifi, mem, cpu, volume. Volume's underline is a real slider.

LEVEL_WIDTH=46
LEVEL=(
  padding_right=-60
  icon.drawing=off
  label.font="$FONT_SECONDARY"
  label.color=$SUBTLE
  label.y_offset=3
  label.padding_right=0
  # The label box overlaps the slider; text lands flush with the underline's left end
  label.padding_left=-80
  label.width=70
  label.align=center
  slider.highlight_color=$SUBTLE
  slider.background.height=2
  slider.background.color=$HL_HIGH
  slider.background.corner_radius=0
  slider.background.y_offset=-8
  slider.knob.drawing=off
)

sketchybar --add slider wifi right $LEVEL_WIDTH \
           --set wifi "${LEVEL[@]}" \
                      script="$PLUGIN_DIR/wifi.sh" \
                      click_script="open 'x-apple.systempreferences:com.apple.wifi-settings-extension'" \
           --subscribe wifi wifi_change system_woke \
           --add slider mem right $LEVEL_WIDTH \
           --set mem "${LEVEL[@]}" \
                     click_script="open -a 'Activity Monitor'" \
           --add slider cpu right $LEVEL_WIDTH \
           --set cpu "${LEVEL[@]}" \
                     update_freq=5 \
                     script="$PLUGIN_DIR/system.sh" \
                     click_script="open -a 'Activity Monitor'" \
           --add slider volume right $LEVEL_WIDTH \
           --set volume "${LEVEL[@]}" \
                        script="$PLUGIN_DIR/volume.sh" \
           --subscribe volume volume_change mouse.clicked
