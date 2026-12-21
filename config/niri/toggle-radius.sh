#!/usr/bin/env bash

FILE="$HOME/.config/niri/radius.kdl"
STATE_FILE="$HOME/.cache/niri-radius"

# Ensure state directory exists
mkdir -p "$(dirname "$STATE_FILE")"

# Default state
[ -f "$STATE_FILE" ] || echo "10" > "$STATE_FILE"

STATE=$(cat "$STATE_FILE")

if [ "$STATE" = "10" ]; then
    echo "0" > "$STATE_FILE"
    cat > "$FILE" <<'EOF'
layout {
    gaps 0
}

window-rule {
    geometry-corner-radius 0
    clip-to-geometry true
}
EOF
    notify-send "UI Mode" "Sharp (0px gaps/radius)"
else
    echo "10" > "$STATE_FILE"
    cat > "$FILE" <<'EOF'
layout {
    gaps 20
}

window-rule {
    geometry-corner-radius 10
    clip-to-geometry true
}
EOF
    notify-send "UI Mode" "Normal (5px gaps, 10px radius)"
fi

# Reload niri safely
if ! niri msg action load-config-file >/dev/null 2>&1; then
    notify-send "niri" "Failed to reload config" --urgency=critical
fi
