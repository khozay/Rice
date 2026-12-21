#!/usr/bin/env bash

## Wofi Network Menu - migrated from fuzzel

# Options
wifi='󰖩  WiFi'
ethernet='󰈀  Ethernet'
bluetooth='󰂯  Bluetooth'
vpn='󰖂  VPN'
hotspot='󰖩  Hotspot'
disconnect='󰛳  Disconnect'

# Wofi dmenu function
wofi_cmd() {
    if pgrep -x "wofi" > /dev/null; then
        pkill wofi
        exit
    fi
    wofi --dmenu \
        --conf "$HOME/.config/wofi/network/network.conf" \
        --style "$HOME/.config/wofi/network/network.css" \
        "$@"
}

# Pass variables to wofi
run_wofi() {
    printf "%s\n%s\n%s\n%s\n%s\n%s\n" "$wifi" "$ethernet" "$bluetooth" "$vpn" "$hotspot" "$disconnect" | wofi_cmd
}

# Execute Command
run_cmd() {
    if [[ "$1" == '--wifi' ]]; then
        # Trigger background scan for next time
        nmcli device wifi rescan >/dev/null 2>&1 &
        
        selection=$(nmcli -t -f IN-USE,SSID,SIGNAL device wifi list --rescan no | \
            sort -t: -k3 -nr | \
            awk -F: '{
                bars = ($3>75?"▂▄▆█":$3>50?"▂▄▆":$3>25?"▂▄":"▂")
                print ($1=="*"?"● ":"○ ") $2 " " bars " (" $3 "%)"
            }' | \
            wofi_cmd --prompt "WiFi: ")
        if [[ -n "$selection" ]]; then
            ssid=$(echo "$selection" | sed 's/^[●○] //' | sed 's/ ▂▄▆█ ([0-9]\+%)//' | sed 's/ ▂▄▆ ([0-9]\+%)//' | sed 's/ ▂▄ ([0-9]\+%)//' | sed 's/ ▂ ([0-9]\+%)//')
            notify-send "WiFi" "Connecting to $ssid..."
            nmcli device wifi connect "$ssid" >/dev/null 2>&1 && \
                notify-send "WiFi" "Connected to $ssid" || \
                notify-send "WiFi" "Failed to connect"
        fi
    elif [[ "$1" == '--ethernet' ]]; then
        # Show all ethernet connections (active and available)
        eth_list=$(nmcli -t -f NAME,TYPE,DEVICE,STATE connection show | awk -F: '$2=="802-3-ethernet" {print $1 " (" $3 ") - " $4}')
        if [[ -n "$eth_list" ]]; then
            selection=$(echo "$eth_list" | wofi_cmd --prompt "Ethernet: ")
            if [[ -n "$selection" ]]; then
                conn_name=$(echo "$selection" | sed 's/ (.*)//')
                notify-send "Ethernet" "Connecting to $conn_name..."
                nmcli connection up "$conn_name" >/dev/null 2>&1 && \
                    notify-send "Ethernet" "Connected to $conn_name" || \
                    notify-send "Ethernet" "Failed to connect $conn_name"
            fi
        else
            notify-send "Ethernet" "No ethernet connections available"
        fi
    elif [[ "$1" == '--bluetooth' ]]; then
        # Get paired devices with just names (hide MAC)
        selection=$(bluetoothctl devices | awk '{print substr($0, index($0,$3))}' | wofi_cmd --prompt "Bluetooth: ")
        if [[ -n "$selection" ]]; then
            # Find MAC by name
            mac=$(bluetoothctl devices | grep "$selection" | awk '{print $2}')
            notify-send "Bluetooth" "Connecting to $selection..."
            bluetoothctl connect "$mac" >/dev/null 2>&1 && \
                notify-send "Bluetooth" "Connected to $selection" || \
                notify-send "Bluetooth" "Failed to connect $selection"
        fi
    elif [[ "$1" == '--vpn' ]]; then
        selection=$(nmcli -t -f NAME,TYPE connection show | grep vpn | cut -d: -f1 | wofi_cmd --prompt "VPN: ")
        if [[ -n "$selection" ]]; then
            notify-send "VPN" "Connecting to $selection..."
            nmcli connection up "$selection" >/dev/null 2>&1 && \
                notify-send "VPN" "Connected to $selection" || \
                notify-send "VPN" "Failed"
        fi
    elif [[ "$1" == '--hotspot' ]]; then
        iface=$(nmcli device status | awk '/wifi/ {print $1; exit}')
        notify-send "Hotspot" "Creating hotspot..."
        nmcli device wifi hotspot ifname "$iface" ssid "MyHotspot" password "password123" >/dev/null 2>&1 && \
            notify-send "Hotspot" "Hotspot created" || \
            notify-send "Hotspot" "Failed"
    elif [[ "$1" == '--disconnect' ]]; then
        # Get both network and bluetooth connections
        networks=$(nmcli -t -f NAME,TYPE connection show --active | \
            awk -F: '{
                if($2=="802-11-wireless") print "󰤨 " $1
                else if($2=="802-3-ethernet") print "󰈀 " $1
                else if($2=="vpn") print "󰖂 " $1
                else print "󰖟 " $1
            }')
        bluetooth_devices=$(bluetoothctl devices Connected 2>/dev/null | awk '{print "󰂯 " substr($0, index($0,$3))}' | sed 's/ (.*)//')
        
        # Combine and show in wofi
        if [[ -n "$networks" && -n "$bluetooth_devices" ]]; then
            selection=$(printf "%s\n%s\n" "$networks" "$bluetooth_devices" | wofi_cmd --prompt "Disconnect: ")
        elif [[ -n "$networks" ]]; then
            selection=$(printf "%s\n" "$networks" | wofi_cmd --prompt "Disconnect: ")
        elif [[ -n "$bluetooth_devices" ]]; then
            selection=$(printf "%s\n" "$bluetooth_devices" | wofi_cmd --prompt "Bluetooth: ")
        fi
        
        if [[ -n "$selection" ]]; then
            # Remove icon and get the actual connection name/MAC
            clean_selection=$(echo "$selection" | sed 's/^󰤨 //; s/^󰈀 //; s/^󰖂 //; s/^󰖟 //; s/^󰂯 //')
            
            if [[ "$selection" == *"󰂯"* ]]; then
                # Handle Bluetooth disconnect - lookup MAC by name
                mac=$(bluetoothctl devices Connected | grep "$clean_selection" | awk '{print $2}')
                notify-send "Bluetooth" "Disconnecting $clean_selection..."
                bluetoothctl disconnect "$mac" >/dev/null 2>&1 && \
                    notify-send "Bluetooth" "Disconnected $clean_selection" || \
                    notify-send "Bluetooth" "Failed to disconnect $clean_selection"
            else
                # Handle network disconnect
                notify-send "Network" "Disconnecting..."
                nmcli connection down "$clean_selection" >/dev/null 2>&1 && \
                    notify-send "Network" "Disconnected" || \
                    notify-send "Network" "Failed"
            fi
        fi
    fi
}

# Actions
chosen="$(run_wofi)"
case ${chosen} in
    "$wifi")
        run_cmd --wifi
        ;;
    "$ethernet")
        run_cmd --ethernet
        ;;
    "$bluetooth")
        run_cmd --bluetooth
        ;;
    "$vpn")
        run_cmd --vpn
        ;;
    "$hotspot")
        run_cmd --hotspot
        ;;
    "$disconnect")
        run_cmd --disconnect
        ;;
esac
