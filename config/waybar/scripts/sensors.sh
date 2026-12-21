#!/bin/bash
# Display CPU temperature using lm-sensors

# Get CPU temperature (Package id)
temp=$(sensors 2>/dev/null | grep "Package id 0:" | awk '{print $4}' | tr -d '+°C')

# Fallback to other common temperature readings
if [ -z "$temp" ]; then
    temp=$(sensors 2>/dev/null | grep "Tdie" | head -1 | awk '{print $2}' | tr -d '+°C')
fi

if [ -z "$temp" ]; then
    temp=$(sensors 2>/dev/null | grep "temp1:" | head -1 | awk '{print $2}' | tr -d '+°C')
fi

if [ -n "$temp" ]; then
    echo "${temp}°C"
else
    echo "N/A"
fi
