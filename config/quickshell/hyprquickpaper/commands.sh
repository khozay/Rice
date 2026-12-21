#!/bin/bash

echo "$1" > "$HOME/.cache/current_wallpaper"
swww img "$1" -t grow --transition-duration 1


