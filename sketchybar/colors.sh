#!/bin/bash

### Gruvbox Dark Color Scheme

# Core Gruvbox Dark tones
export BLACK=0xff282828         # Dark background
export WHITE=0xfffbf1c7         # Light foreground
export RED=0xfffb4934           # Bright red
export GREEN=0xffb8bb26         # Bright green
export BLUE=0xff83a598          # Bright blue
export YELLOW=0xfffabd2f        # Bright yellow
export MAGENTA=0xffd3869b       # Bright purple
export CYAN=0xff8ec07c          # Bright aqua
export PURPLE=0xffd3869b        # Bright purple
export GREY=0xffa89984          # Muted foreground
export LIGHT_GREY=0xffebdbb2    # Soft foreground
export DARK_GREY=0xff1d2021     # Hard dark background
export TRANSPARENT=0x00000000

# Extended Gruvbox Dark palette
export ROSEWATER=0xffd3869b     # Purple accent
export FLAMINGO=0xfffe8019      # Orange accent
export PINK=0xffd3869b          # Purple accent
export MAUVE=0xffd3869b         # Purple accent
export LAVENDER=0xff83a598      # Blue accent
export TEAL=0xff8ec07c          # Aqua accent
export SAPPHIRE=0xff83a598      # Blue accent
export SKY=0xff8ec07c           # Aqua accent
export SURFACE0=0xff282828      # Dark background
export SURFACE1=0xff3c3836      # Dark surface
export SURFACE2=0xff504945      # Raised surface
export OVERLAY0=0xff665c54      # Muted overlay
export OVERLAY1=0xff83a598      # Blue accent overlay
export OVERLAY2=0xffa89984      # Muted foreground overlay
export SUBTEXT0=0xffa89984      # Muted foreground
export SUBTEXT1=0xffebdbb2      # Soft foreground
export TEXT=0xfffbf1c7          # Primary foreground

# Battery colors using Gruvbox Dark
export BATTERY_1=$GREEN         # Full
export BATTERY_2=$YELLOW        # High
export BATTERY_3=$YELLOW        # Medium
export BATTERY_4=$RED           # Low
export BATTERY_5=0xfffb4934     # Critical

# General bar colors (transparent bar, high-contrast text)
export BAR_COLOR=$TRANSPARENT             # Fully transparent bar
export BAR_BORDER_COLOR=0xff3c3836       # Dark surface border
export BACKGROUND_1=0xe63c3836           # Dark translucent pills
export BACKGROUND_2=0xff504945           # Raised surface border
export ICON_COLOR=$WHITE                  # Light icons by default
export LABEL_COLOR=$WHITE                 # Light text by default
export POPUP_BACKGROUND_COLOR=$SURFACE1   # Gruvbox popup background
export POPUP_BORDER_COLOR=$BLUE           # Popup border
export SHADOW_COLOR=$DARK_GREY            # Shadow

# Gruvbox Dark accent colors
export ACCENT_PRIMARY=$BLUE               # Bright blue
export ACCENT_SECONDARY=$GREEN            # Bright green
export ACCENT_TERTIARY=$YELLOW            # Bright yellow
export ACCENT_QUATERNARY=$MAUVE           # Bright purple
export ACCENT_PINK=$PINK                  # Purple accent
