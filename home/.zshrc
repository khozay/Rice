# ███████╗███████╗██╗  ██╗██████╗  ██████╗     ██████╗ ███████╗
# ╚══███╔╝██╔════╝██║  ██║██╔══██╗██╔════╝    ██╔═══██╗██╔════╝
#   ███╔╝ ███████╗███████║██████╔╝██║         ██║   ██║█████╗  
#  ███╔╝  ╚════██║██╔══██║██╔══██╗██║         ██║   ██║██╔══╝  
# ███████╗███████║██║  ██║██║  ██║╚██████╗    ╚██████╔╝██║     
# ╚══════╝╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝     ╚═════╝ ╚═╝     
#                                                              
# ██╗  ██╗██╗  ██╗ ██████╗ ███████╗██╗   ██╗                   
# ██║ ██╔╝██║  ██║██╔═══██╗╚══███╔╝╚██╗ ██╔╝                   
# █████╔╝ ███████║██║   ██║  ███╔╝  ╚████╔╝                    
# ██╔═██╗ ██╔══██║██║   ██║ ███╔╝    ╚██╔╝                     
# ██║  ██╗██║  ██║╚██████╔╝███████╗   ██║                      
# ╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝   ╚═╝                                           

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ============================================================================
# ZINIT
# ============================================================================
ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"
if [[ ! -d "$ZINIT_HOME" ]]; then
  mkdir -p "$(dirname "$ZINIT_HOME")"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "$ZINIT_HOME/zinit.zsh"

autoload -Uz compinit && compinit

# ============================================================================
# PROMPT
# ============================================================================
zinit ice depth=1
zinit light romkatv/powerlevel10k
[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh

# ============================================================================
# PLUGINS
# ============================================================================
zinit light Aloxaf/fzf-tab
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit wait lucid for MichaelAquilina/zsh-autoswitch-virtualenv
export AUTOSWITCH_SILENT=1

zinit snippet OMZP::sudo

# ============================================================================
# COMPLETION & KEYBINDINGS
# ============================================================================
eval "$(dircolors -b)"
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' 'l:|=* r:|=*'
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'lsd --tree --depth=1 --color=always $realpath'

bindkey -e
bindkey '^n' history-search-forward
bindkey '^p' history-search-backward

# ============================================================================
# HISTORY & OPTIONS
# ============================================================================
HISTSIZE=100000
SAVEHIST=$HISTSIZE
HISTFILE="${XDG_CACHE_HOME:-$HOME/.cache}/.zsh_history"

# ============================================================================
# ALIASES & FUNCTIONS
# ============================================================================
source ~/.aliases.zsh
source ~/.functions.zsh

# ============================================================================
# PATH & TOOLS
# ============================================================================

export PATH="$HOME/Projects/Odin:$PATH"

# Java 11
export JAVA_HOME=$HOME/.jdks/jdk-11.0.24
export PATH=$JAVA_HOME/bin:$PATH

# Java 17 (JetBrains Runtime)
export JAVA_HOME=$HOME/.jdks/jbr-17.0.12
export PATH=$JAVA_HOME/bin:$PATH

# Java 21
export JAVA_HOME=$HOME/.jdks/jdk-21.0.11
export PATH=$JAVA_HOME/bin:$PATH

# Flutter
# export PATH="$HOME/.local/bin:/opt/flutter/bin:$PATH"

# Android SDK
export ANDROID_HOME="$HOME/AndroidSDK"
export PATH="$ANDROID_HOME/platform-tools:$ANDROID_HOME/cmdline-tools/latest/bin:$PATH"
# zoxide
# eval "$(zoxide init --cmd cd zsh)"

# fnm (Node.js)
# eval "$(fnm env)"

# ============================================================================
# FZF (interactive only)
# ============================================================================
if [[ $- == *i* ]]; then
  source /usr/share/doc/fzf/examples/key-bindings.zsh 2>/dev/null
  source /usr/share/doc/fzf/examples/completion.zsh 2>/dev/null
fi

# ============================================================================
# CONDA (keep last)
# ============================================================================

# __conda_setup="$('/home/khozy/miniconda3/bin/conda' 'shell.zsh' 'hook' 2>/dev/null)"
# if [[ $? -eq 0 ]]; then
#   eval "$__conda_setup"
# else
#   source /home/khozy/miniconda3/etc/profile.d/conda.sh 2>/dev/null
# fi
# unset __conda_setup


# ============================================================================
# different tools
# ============================================================================
export PATH=$PATH:/usr/sbin:/sbin
export PATH=$HOME/bin:$PATH
export PATH=$HOME/.npm-global/bin:$PATH

export PATH="$HOME/.cargo/bin:$PATH"

# --- Wayland & Display ---
export MOZ_ENABLE_WAYLAND=1
export ELECTRON_OZONE_PLATFORM_HINT=wayland
export QT_WAYLAND_DISABLE_WINDOWDECORATION=1
export XDG_SESSION_TYPE=wayland
export XDG_CURRENT_DESKTOP=niri

# --- Cursor Settings ---
export XCURSOR_THEME="Bibata-Modern-Classic"
export XCURSOR_SIZE=16
export XCURSOR_PATH="${XCURSOR_PATH:+${XCURSOR_PATH}:}$HOME/.local/share/icons"

# Sync GTK Settings (The "Hammer" method)
if [[ -n "$DISPLAY" || -n "$WAYLAND_DISPLAY" ]]; then
    gsettings set org.gnome.desktop.interface cursor-theme "$XCURSOR_THEME" &>/dev/null
    gsettings set org.gnome.desktop.interface cursor-size "$XCURSOR_SIZE" &>/dev/null
fi

# Added by LM Studio CLI (lms)
export PATH="$PATH:/home/khozy/.lmstudio/bin"
# End of LM Studio CLI section


. "$HOME/.local/share/../bin/env"
export PATH=$PATH:/opt/zig

# Added by Antigravity CLI installer
export PATH="/home/khozy/.local/bin:$PATH"

# opencode
export PATH=/home/khozy/.opencode/bin:$PATH
