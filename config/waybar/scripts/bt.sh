#!/bin/sh
if ! bluetoothctl show | grep -q "Powered: yes"; then
    echo "NO BT"
    exit
fi
device=$(bluetoothctl devices Connected | awk '{print $2}')
if [ -n "$device" ]; then
    name=$(bluetoothctl info "$device" | grep "Name" | cut -d ' ' -f2-)
    echo "$name"
else
    echo "IDLE"
fi
