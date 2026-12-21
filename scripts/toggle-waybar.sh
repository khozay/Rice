#!/usr/bin/env bash
# Toggle waybar

if pgrep waybar > /dev/null 2>&1; then
    killall waybar
else
    waybar &
fi
