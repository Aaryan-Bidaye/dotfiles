#!/usr/bin/env bash

DEV="kbd_backlight"

cur=$(brightnessctl -d "$DEV" g 2>/dev/null) || exit 0
max=$(brightnessctl -d "$DEV" m 2>/dev/null) || exit 0

if [ "$cur" -eq 0 ]; then
  echo " off"
else
  pct=$(( cur * 100 / max ))
  echo " ${pct}%"
fi
