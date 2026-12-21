```text
█ ▄▀ █▄▄   ▄▄  ▄▄▄▄ ▄  ▄ █  ▄▄▄     ▄ ▄▄ ▀  ▄▄▄  ▄▄
█▀▄  █  █ █  █  ▄▀  █  █   ▀▀▄▄     █▀   █ █    █▀▀▀
▀  ▀ ▀  ▀  ▀▀  ▀▀▀▀  ▀▀█   ▀▀▀      ▀    ▀  ▀▀▀  ▀▀▀
                     ▀▀
```

Centralized collection of my Wayland (`niri`) ricing configuration, dotfiles, scripts, custom app settings, and system inventories.

## Stack Overview

| Component | Tool | Config |
| --- | --- | --- |
| **Compositor / WM** | `niri` (Wayland) + `xwayland-satellite` | `config/niri/` |
| **Bar** | `waybar` | `config/waybar/` |
| **Launcher / Menus** | `wofi` (launcher, network, power) | `config/wofi/` |
| **Notifications** | `mako` | `config/mako/config` |
| **Wallpaper Daemon** | `swww` / `swww-daemon` | started by `config/niri/config.kdl` |
| **Wallpaper Picker** | `quickshell` (`hyprquickpaper`) | `config/quickshell/hyprquickpaper/` |
| **Screen Locker** | `swaylock` | invoked from `niri` (`Super+Alt+L`) |
| **Terminals** | `foot` (default), `alacritty`, `nargis` | `config/foot/`, `config/alacritty/`, `config/nargis/` |
| **Shell & Prompt** | `zsh` + `zinit` + `powerlevel10k` (`fish` minimal) | `home/.zshrc`, `home/.p10k.zsh`, `config/fish/` |
| **Multiplexer** | `tmux` (TPM + Catppuccin + smart-splits) | `config/tmux/tmux.conf` |
| **System Fetch** | `fastfetch` | `config/fastfetch/` |
| **Monitors** | `btop`, `htop` | `config/btop/btop.conf`, `config/htop/htoprc` |
| **Editors** | `nvim` (Lazy.nvim + `dark_flat.nvim`), `matn`, `VSCodium`, `lite-xl` | `config/nvim/`, `config/matn/`, `config/VSCodium/User/`, `config/lite-xl/` |
| **File Manager** | `qurbaqa` (default `inode/directory`) | `config/qurbaqa/settings.json` |
| **GTK / Qt Theming** | GTK 2/3/4, `qt5ct`, `qt6ct`, `kdeglobals`, `dconf` | `config/gtk-*/`, `config/qt5ct/`, `config/qt6ct/`, `system/dconf-gnome-interface.ini` |
| **Portals / Displays** | `xdg-desktop-portal` (`wlr` screencast/screenshot), `monitors.xml` | `config/xdg-desktop-portal/`, `config/monitors.xml` |

## Theme & Typography

- **Primary Font:** `FantasqueSansM Nerd Font` / `FantasqueSansM Nerd Font Mono`
- **Other Active Editor Fonts:** `Iosevka Nerd Font` (`matn`), plus font inventory in `system/fonts.txt`
- **Palette:** Catppuccin Mocha across `niri`, `waybar`, `wofi`, `mako`, `foot`, `fastfetch`, `tmux` (Dracula colors in `alacritty.toml`, Tokyo Night in `btop.conf`, Monokai Pro Filter Octagon in `VSCodium`, dark_flat in `nvim`)
- **Cursor Theme:** `Bibata-Modern-Classic` (24px in `niri`, 16px in `dconf`)
- **Icon Theme:** `Papirus-Dark` (`qt5ct`/`qt6ct`/`mako`), `ePapirus` (`gtk-3.0`)
- **GTK Theme:** `Arc-Dark` (`gtk-3.0`), `Adwaita-dark` (`gtk-4.0` / `dconf`)
- **Qt Style:** `Fusion` with `darker.conf`

## Directory Structure

```text
Rice/
├── config/          # Live configs mirrored from ~/.config/
│   ├── alacritty/
│   ├── btop/        # btop.conf + themes/ (logs excluded)
│   ├── fastfetch/
│   ├── fish/
│   ├── fontconfig/
│   ├── foot/
│   ├── gtk-2.0/, gtk-3.0/, gtk-4.0/  # settings/css/bookmarks (binary gresources excluded)
│   ├── htop/
│   ├── lite-xl/     # init.lua, user_settings.lua, colors/, fonts/
│   ├── mako/
│   ├── matn/        # settings, keybindings, themes (caches/extensions/sessions excluded)
│   ├── nargis/
│   ├── niri/
│   ├── nvim/
│   ├── qt5ct/, qt6ct/
│   ├── quickshell/hyprquickpaper/  # .git excluded (upstream below)
│   ├── qurbaqa/
│   ├── tmux/
│   ├── VSCodium/User/  # settings.json + custom-ui.css
│   ├── waybar/      # config, style.css, scripts/
│   ├── wofi/        # launcher, network, power
│   ├── xdg-desktop-portal/
│   ├── dolphinrc, kdeglobals, mimeapps.list, monitors.xml, xdg-terminals.list
├── home/            # Dotfiles mirrored from ~/
│   ├── .aliases.zsh, .functions.zsh, .p10k.zsh, .zshenv, .zshrc
│   ├── .profile, .gitconfig, .ideavimrc, .clang-format, .clangd
├── legacy-x11/      # Older X11 dotfiles (.Xresources, .Xdefaults, .xinitrc, .xprofile, .fehbg)
├── scripts/         # Helper scripts from ~/.local/bin/
├── system/          # Inventories & state snapshots (no large binaries copied)
│   ├── current-wallpaper.txt
│   ├── dconf-gnome-interface.ini
│   ├── fonts.txt
│   ├── icons-and-themes.txt
│   ├── niri-radius-state.txt
│   ├── packages.txt
│   └── wallpapers.txt
├── sync.sh          # Pull latest live configs from this system into this folder
└── restore.sh       # Copy configs back to the system (dry-run by default; --apply backs up first)
```

## Key `niri` Bindings

| Binding | Action |
| --- | --- |
| `Mod+Return` | Open `foot` |
| `Mod+D` | Wofi app launcher (`~/.config/wofi/launcher/launcher.sh`) |
| `Mod+X` | Wofi power menu (`~/.config/wofi/power/power.sh`) |
| `Mod+N` | Wofi network menu (`~/.config/wofi/network/network.sh`) |
| `Mod+W` | Wallpaper picker (`quickshell -c hyprquickpaper`) |
| `Mod+B` | Toggle Waybar (`~/.local/bin/toggle-waybar.sh`) |
| `Mod+Shift+C` | Toggle gaps/corner radius (`~/.config/niri/toggle-radius.sh`) |
| `Super+Alt+L` | Lock screen (`swaylock`) |
| `Mod+O` | Toggle overview |
| `Mod+Shift+Q` | Close window |
| `Mod+H` / `Mod+L` / Arrows | Focus column / window |
| `Mod+J` / `Mod+K` / `Mod+1..9` | Switch workspace |
| `Mod+M` / `Mod+V` | Maximize to edges / toggle floating |
| `Print` / `Ctrl+Print` / `Alt+Print` | Screenshot / screen / window |
| `Mod+Shift+/` | Show hotkey overlay |

## Large Assets Not Duplicated Here

To keep this folder lightweight and git-friendly, large binary assets stay in their system locations and are listed in `system/`:

- **Wallpapers:** `~/Pictures/Wallpaper/` (see `system/wallpapers.txt`, active in `system/current-wallpaper.txt`)
- **Fonts:** `~/.fonts/` and `~/.local/share/fonts/` (see `system/fonts.txt`)
- **Themes & Icons:** `~/.themes/` (`WhiteSur-*`) and `~/.local/share/icons/` (`Bibata-Modern-Classic`) — see `system/icons-and-themes.txt`
- **GTK GResources:** `~/.config/gtk-3.0/gtk.gresource` and `~/.config/gtk-4.0/gtk.gresource`
- **Upstream `hyprquickpaper`:** `https://github.com/iamsurjog/hyprquickpaper.git`

## Usage

Re-collect your latest live configs into this folder:

```bash
./sync.sh
```

Preview restoring configs onto a machine (no changes made):

```bash
./restore.sh
```

Apply restore (existing files are backed up to `~/.rice_backup_<timestamp>` first):

```bash
./restore.sh --apply
```
