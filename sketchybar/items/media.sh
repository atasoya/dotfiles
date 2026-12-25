#!/bin/bash

# Now playing from Spotify and Music. Both apps post a distributed
# notification on every track or state change, so no polling is needed.
# While a DUE stamp shows, media hides: the stamp outranks it and the
# right side must stay clear of the notch.

sketchybar --add event spotify_change com.spotify.client.PlaybackStateChanged \
           --add event music_change com.apple.Music.playerInfo \
           --add event media_refresh \
           --add item media right \
           --set media icon.font="$FONT_APPS" \
                       icon.color=$SUBTLE \
                       label.font="$FONT_SECONDARY" \
                       label.color=$SUBTLE \
                       padding_right=10 \
                       drawing=off \
                       updates=on \
                       script="$PLUGIN_DIR/media.sh" \
                       click_script="$PLUGIN_DIR/media.sh toggle" \
           --subscribe media spotify_change music_change media_refresh system_woke
