#!/usr/bin/env bash

## Wofi Launcher - replacement

if pgrep -x "wofi" > /dev/null; then
    pkill wofi
else
    wofi --conf "$HOME/.config/wofi/launcher/launcher.conf" --style "$HOME/.config/wofi/launcher/launcher.css" "$@"
fi
