#!/usr/bin/env bash

# Get WiFi status
WIFI_INTERFACE=$(ip link show | grep -E '^[0-9]+: wl' | awk -F': ' '{print $2}')
WIFI_SSID=""
WIFI_CONNECTED=false

if [ -n "$WIFI_INTERFACE" ]; then
    WIFI_SSID=$(iwgetid -r "$WIFI_INTERFACE" 2>/dev/null)
    if [ -n "$WIFI_SSID" ]; then
        WIFI_CONNECTED=true
    fi
fi

# Get Ethernet status (any wired interface that's UP)
ETH_INTERFACE=$(ip link show | grep -E '^[0-9]+: (en|eth)' | grep 'state UP' | awk -F': ' '{print $2}' | head -1)
ETH_CONNECTED=false

if [ -n "$ETH_INTERFACE" ]; then
    # Check if it has an IP
    if ip addr show "$ETH_INTERFACE" | grep -q "inet "; then
        ETH_CONNECTED=true
    fi
fi

# Build output
OUTPUT=""
TOOLTIP=""

if $WIFI_CONNECTED && $ETH_CONNECTED; then
    # Both connected
    OUTPUT="WIFI:${WIFI_SSID} WIRED:${ETH_INTERFACE}"
    TOOLTIP="WiFi: ${WIFI_SSID} (${WIFI_INTERFACE})\nEthernet: ${ETH_INTERFACE}"
elif $WIFI_CONNECTED; then
    # Only WiFi
    OUTPUT="WIFI:${WIFI_SSID}"
    TOOLTIP="WiFi: ${WIFI_SSID}\nInterface: ${WIFI_INTERFACE}"
elif $ETH_CONNECTED; then
    # Only Ethernet
    OUTPUT="WIRED:${ETH_INTERFACE}"
    TOOLTIP="Ethernet: ${ETH_INTERFACE}"
else
    # Disconnected
    OUTPUT="AUTISTIC MODE"
    TOOLTIP="No network connection"
fi

echo "{\"text\":\"${OUTPUT}\",\"tooltip\":\"${TOOLTIP}\"}"
