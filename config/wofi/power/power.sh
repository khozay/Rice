#!/usr/bin/env bash

## Wofi Power Menu - migrated from fuzzel

# Options
shutdown='⏻  Shutdown'
reboot='󰜉  Reboot'
suspend='󰤄  Suspend'
logout='󰍃  Logout'

# Check for existing wofi instance
if pgrep -x "wofi" > /dev/null; then
    pkill wofi
    exit
fi

# Prompt
chosen=$(printf "%s\n%s\n%s\n%s\n" "$shutdown" "$reboot" "$suspend" "$logout" | \
    wofi --dmenu \
        --conf "$HOME/.config/wofi/power/power.conf" \
        --style "$HOME/.config/wofi/power/power.css")

# Confirmation
confirm() {
    choice=$(printf "Yes\nNo" | wofi --dmenu \
        --conf "$HOME/.config/wofi/power/power.conf" \
        --style "$HOME/.config/wofi/power/power.css" \
        --prompt "Confirm?")
    [[ "$choice" == "Yes" ]]
}

case ${chosen} in
    "$shutdown")
        confirm && systemctl poweroff
        ;;
    "$reboot")
        confirm && systemctl reboot
        ;;
    "$suspend")
        confirm && systemctl suspend
        ;;
    "$logout")
        confirm && niri msg action quit
        ;;
esac
