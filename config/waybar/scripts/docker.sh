#!/usr/bin/env bash

# Check if docker daemon is running
if ! docker info >/dev/null 2>&1; then
    echo '{"text":"DOWN","class":"error","tooltip":"Docker daemon not running"}'
    exit 0
fi

# Get container stats
TOTAL=$(docker ps -a -q 2>/dev/null | wc -l)
RUNNING=$(docker ps -q 2>/dev/null | wc -l)

# Build tooltip with container names
if [ "$RUNNING" -eq 0 ]; then
    tooltip="No running containers"
else
    RUNNING_NAMES=$(docker ps --format "{{.Names}}" 2>/dev/null | tr '\n' ', ' | sed 's/, $//')
    tooltip="Running: $RUNNING/$TOTAL\n$RUNNING_NAMES"
fi

# Determine class based on state
CLASS=""
if [ "$TOTAL" -eq 0 ]; then
    CLASS="warning"
elif [ "$RUNNING" -lt "$TOTAL" ]; then
    CLASS="critical"
fi

# Output JSON for Waybar
echo "{\"text\":\" $RUNNING/$TOTAL\",\"class\":\"$CLASS\",\"tooltip\":\"$tooltip\"}"
