#!/usr/bin/env bash
set -euo pipefail

# Safely restore configs from this folder to ~/.config, ~, and ~/.local/bin.
# Dry-run by default. Pass --apply to actually copy files (existing targets are backed up first).

RICE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APPLY=0
if [ "${1:-}" = "--apply" ]; then
    APPLY=1
fi

BACKUP_DIR="$HOME/.rice_backup_$(date +%Y%m%d_%H%M%S)"

copy_item() {
    local src="$1"
    local dst="$2"
    if [ "$APPLY" -eq 0 ]; then
        echo "[dry-run] $src -> $dst"
        return
    fi
    mkdir -p "$(dirname "$dst")"
    if [ -e "$dst" ] || [ -L "$dst" ]; then
        local rel="${dst#"$HOME"/}"
        mkdir -p "$BACKUP_DIR/$(dirname "$rel")"
        cp -a "$dst" "$BACKUP_DIR/$rel"
    fi
    cp -a "$src" "$dst"
    echo "[copied] $dst"
}

echo "Mode: $([ "$APPLY" -eq 1 ] && echo "APPLY (backup -> $BACKUP_DIR)" || echo "DRY-RUN (pass --apply to make changes)")"

# Restore ~/.config subdirectories & files
for item in "$RICE_DIR/config"/*; do
    name="$(basename "$item")"
    if [ "$name" = "VSCodium" ] && [ -d "$item/User" ]; then
        for f in "$item/User"/*; do
            [ -e "$f" ] && copy_item "$f" "$HOME/.config/VSCodium/User/$(basename "$f")"
        done
    elif [ -d "$item" ]; then
        while IFS= read -r -d '' f; do
            rel="${f#"$item"/}"
            copy_item "$f" "$HOME/.config/$name/$rel"
        done < <(find "$item" -type f -print0)
    else
        copy_item "$item" "$HOME/.config/$name"
    fi
done

# Restore home dotfiles
for f in "$RICE_DIR/home"/.* "$RICE_DIR/home"/*; do
    [ -f "$f" ] || continue
    copy_item "$f" "$HOME/$(basename "$f")"
done

# Restore helper scripts
for f in "$RICE_DIR/scripts"/*; do
    [ -f "$f" ] || continue
    copy_item "$f" "$HOME/.local/bin/$(basename "$f")"
done

# Optional dconf restore hint
if [ -f "$RICE_DIR/system/dconf-gnome-interface.ini" ]; then
    if [ "$APPLY" -eq 1 ] && command -v dconf >/dev/null 2>&1; then
        dconf load /org/gnome/desktop/interface/ < "$RICE_DIR/system/dconf-gnome-interface.ini"
        echo "[loaded] dconf /org/gnome/desktop/interface/"
    else
        echo "[dry-run] dconf load /org/gnome/desktop/interface/ < $RICE_DIR/system/dconf-gnome-interface.ini"
    fi
fi

echo "Done. (Legacy X11 dotfiles in legacy-x11/ are intentionally not auto-restored.)"
