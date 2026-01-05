#!/usr/bin/env bash

DEV="kbd_backlight"

cur=$(brightnessctl -d "$DEV" g 2>/dev/null) || exit 0

if [ "$cur" -eq 0 ]; then
  brightnessctl -d "$DEV" set 50%
else
  brightnessctl -d "$DEV" set 0
fi
