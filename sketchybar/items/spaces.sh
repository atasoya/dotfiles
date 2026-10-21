#!/bin/sh

# Source colors and variables
source "$CONFIG_DIR/colors.sh"
source "$CONFIG_DIR/icons.sh"

# Aerospace workspace integration using built-in event system
sketchybar --add event aerospace_workspace_change

# Map workspace IDs to icons
get_space_icon() {
    case $1 in
        1) echo "$SPACE_1" ;;  # Coding
        2) echo "$SPACE_2" ;;  # Browser
        3) echo "$SPACE_3" ;;  # Study
        4) echo "$SPACE_4" ;;  # Entertainment
        5) echo "$SPACE_5" ;;  # Misc
        6) echo "$SPACE_6" ;;  # AI
        *) echo "" ;;         # Fallback
    esac
}

# Create space items for workspaces 1-6
for sid in 1 2 3 4 5 6; do
    SPACE_ICON=$(get_space_icon $sid)
    
    sketchybar --add item space.$sid left \
        --subscribe space.$sid aerospace_workspace_change \
        --set space.$sid \
        icon="$sid" \
        icon.font="SF Pro:Bold:11.0" \
        icon.color=$SUBTEXT0 \
        icon.padding_left=6 \
        icon.padding_right=2 \
        icon.drawing=on \
        label="$SPACE_ICON" \
        label.font="sketchybar-app-font:Regular:16.0" \
        label.color=$SUBTEXT0 \
        label.padding_left=2 \
        label.padding_right=6 \
        label.drawing=on \
        drawing=on \
        padding_left=2 \
        padding_right=2 \
        background.drawing=off \
        click_script="aerospace workspace $sid" \
        script="$PLUGIN_DIR/aerospace.sh $sid"
done

# Set workspace 1 as initially focused (default)
sketchybar --set space.1 \
    icon.color=$YELLOW \
    label.color=$YELLOW

# Create bracket to group apple logo + all spaces in one pill
sketchybar --add bracket spaces_bracket apple.logo space.1 space.2 space.3 space.4 space.5 space.6 \
           --set spaces_bracket \
           background.color=$SURFACE1 \
           background.border_color=$OVERLAY0 \
           background.border_width=1 \
           background.corner_radius=14 \
           background.height=28 \
           background.drawing=on
