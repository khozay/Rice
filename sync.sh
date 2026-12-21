#!/usr/bin/env bash
set -euo pipefail

# Re-collect live ricing configs from this system into this folder.

RICE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CFG="$HOME/.config"

echo "Syncing live configs into $RICE_DIR ..."

mkdir -p "$RICE_DIR/config" "$RICE_DIR/home" "$RICE_DIR/legacy-x11" "$RICE_DIR/scripts" "$RICE_DIR/system"

# ~/.config directories copied in full (cleaned where needed)
for dir in alacritty fastfetch fish fontconfig foot gtk-2.0 htop mako nargis niri nvim qt5ct qt6ct qurbaqa tmux waybar wofi xdg-desktop-portal; do
    if [ -d "$CFG/$dir" ]; then
        rm -rf "$RICE_DIR/config/$dir"
        cp -a "$CFG/$dir" "$RICE_DIR/config/$dir"
    fi
done
rm -rf "$RICE_DIR/config/waybar/.claude" "$RICE_DIR/config/fastfetch/config.jsonc.bak"

# btop (skip logs)
if [ -d "$CFG/btop" ]; then
    rm -rf "$RICE_DIR/config/btop"
    mkdir -p "$RICE_DIR/config/btop"
    [ -f "$CFG/btop/btop.conf" ] && cp -a "$CFG/btop/btop.conf" "$RICE_DIR/config/btop/"
    [ -d "$CFG/btop/themes" ] && cp -a "$CFG/btop/themes" "$RICE_DIR/config/btop/"
fi

# gtk-3.0 / gtk-4.0 (skip large gtk.gresource & thumbnail.png)
for gdir in gtk-3.0 gtk-4.0; do
    if [ -d "$CFG/$gdir" ]; then
        rm -rf "$RICE_DIR/config/$gdir"
        mkdir -p "$RICE_DIR/config/$gdir"
        for f in settings.ini gtk.css gtk-dark.css bookmarks; do
            [ -f "$CFG/$gdir/$f" ] && cp -a "$CFG/$gdir/$f" "$RICE_DIR/config/$gdir/"
        done
    fi
done

# quickshell/hyprquickpaper (skip .git)
if [ -d "$CFG/quickshell/hyprquickpaper" ]; then
    rm -rf "$RICE_DIR/config/quickshell/hyprquickpaper"
    mkdir -p "$RICE_DIR/config/quickshell"
    cp -a "$CFG/quickshell/hyprquickpaper" "$RICE_DIR/config/quickshell/"
    rm -rf "$RICE_DIR/config/quickshell/hyprquickpaper/.git"
fi

# VSCodium User styling & settings
if [ -d "$CFG/VSCodium/User" ]; then
    mkdir -p "$RICE_DIR/config/VSCodium/User"
    for f in settings.json custom-ui.css keybindings.json; do
        [ -s "$CFG/VSCodium/User/$f" ] && cp -a "$CFG/VSCodium/User/$f" "$RICE_DIR/config/VSCodium/User/"
    done
fi

# lite-xl (skip session/storage/ws)
if [ -d "$CFG/lite-xl" ]; then
    rm -rf "$RICE_DIR/config/lite-xl"
    mkdir -p "$RICE_DIR/config/lite-xl"
    for item in init.lua user_settings.lua colors fonts; do
        [ -e "$CFG/lite-xl/$item" ] && cp -a "$CFG/lite-xl/$item" "$RICE_DIR/config/lite-xl/"
    done
fi

# matn (config/theme files only; skip extensions/api/sessions/backups/history)
if [ -d "$CFG/matn" ]; then
    rm -rf "$RICE_DIR/config/matn"
    mkdir -p "$RICE_DIR/config/matn"
    for item in \
        active_theme.txt active_editor_theme.txt active_ui_theme.txt active_icon_provider.txt \
        app_defaults.jsonc auto_indent.txt blurred_background.txt breadcrumb_visible.txt \
        caret_blink.txt caret_blink_ms.txt editor_font_family.txt editor_font_size.txt \
        font_size.txt insert_spaces.txt keybindings.json line_height.txt line_wrap.txt \
        minimap_visible.txt project_tree_indent_size.txt project_tree_row_height.txt \
        project_tree_show_hidden.txt project_tree_smooth_scrolling.txt scroll_moves_cursor.txt \
        show_icons.txt smooth_scrolling.txt smooth_zoom.txt sticky_scroll_visible.txt \
        tab_bar_height.txt tab_bar_visible.txt tab_size.txt tui_settings.json \
        ui_font_family.txt ui_font_size.txt use_tabs.txt window_opacity.txt themes; do
        [ -e "$CFG/matn/$item" ] && cp -a "$CFG/matn/$item" "$RICE_DIR/config/matn/"
    done
fi

# Loose ~/.config files
for f in kdeglobals dolphinrc mimeapps.list monitors.xml xdg-terminals.list; do
    [ -f "$CFG/$f" ] && cp -a "$CFG/$f" "$RICE_DIR/config/"
done

# Home dotfiles
for f in .zshrc .zshenv .aliases.zsh .functions.zsh .p10k.zsh .profile .ideavimrc .clang-format .clangd .gitconfig; do
    [ -f "$HOME/$f" ] && cp -a "$HOME/$f" "$RICE_DIR/home/"
done

# Legacy X11 dotfiles
for f in .Xresources .Xdefaults .xinitrc .xprofile .fehbg; do
    [ -f "$HOME/$f" ] && cp -a "$HOME/$f" "$RICE_DIR/legacy-x11/"
done

# Helper scripts from ~/.local/bin
for f in asus_fnlock.sh changeBrightness.sh changeVolume.sh install-jetbrains-mono.sh install-neovim.sh open-remote.sh tmux-sessionizer.sh toggle-waybar.sh toggleMicMute.sh toggleTouchpad.sh; do
    [ -f "$HOME/.local/bin/$f" ] && cp -a "$HOME/.local/bin/$f" "$RICE_DIR/scripts/"
done

# System state & inventories
command -v dconf >/dev/null 2>&1 && dconf dump /org/gnome/desktop/interface/ > "$RICE_DIR/system/dconf-gnome-interface.ini" || true
[ -f "$HOME/.cache/current_wallpaper" ] && cp -f "$HOME/.cache/current_wallpaper" "$RICE_DIR/system/current-wallpaper.txt"
[ -f "$HOME/.cache/niri-radius" ] && cp -f "$HOME/.cache/niri-radius" "$RICE_DIR/system/niri-radius-state.txt"
[ -d "$HOME/Pictures/Wallpaper" ] && ls -1 "$HOME/Pictures/Wallpaper" > "$RICE_DIR/system/wallpapers.txt"

{
    echo "# ~/.fonts"
    ls -1 "$HOME/.fonts" 2>/dev/null || true
    echo ""
    echo "# ~/.local/share/fonts (top-level entries)"
    ls -1 "$HOME/.local/share/fonts" 2>/dev/null || true
} > "$RICE_DIR/system/fonts.txt"

{
    echo "# ~/.themes"
    ls -1 "$HOME/.themes" 2>/dev/null || true
    echo ""
    echo "# ~/.local/share/icons"
    ls -1 "$HOME/.local/share/icons" 2>/dev/null || true
    echo ""
    echo "# /usr/share/icons (relevant)"
    ls -1 /usr/share/icons 2>/dev/null | grep -iE 'papirus|adwaita|bibata|breeze|hicolor' || true
} > "$RICE_DIR/system/icons-and-themes.txt"

{
    echo "# Installed Rice Tools & Locations"
    echo "# Generated: $(date -Iseconds)"
    echo ""
    for cmd in niri waybar wofi mako foot alacritty swww swww-daemon quickshell swaylock fastfetch btop htop tmux zsh fzf lsd fdfind batcat zoxide brightnessctl wpctl playerctl blueman-manager pavucontrol nmcli wl-copy xwayland-satellite duf lazydocker sensors; do
        p=$(command -v "$cmd" 2>/dev/null || true)
        if [ -n "$p" ]; then printf "%-20s %s\n" "$cmd" "$p"; else printf "%-20s MISSING\n" "$cmd"; fi
    done
    for bin in nvim m3wal matn nargis qurbaqa; do
        if [ -e "$HOME/.local/bin/$bin" ]; then
            printf "%-20s %s\n" "$bin" "$(readlink -f "$HOME/.local/bin/$bin")"
        fi
    done
} > "$RICE_DIR/system/packages.txt"

echo "Done."
