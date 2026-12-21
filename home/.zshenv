#  ███████╗███████╗██╗  ██╗███████╗███╗   ██╗██╗   ██╗    ██████╗ ███████╗
#  ╚══███╔╝██╔════╝██║  ██║██╔════╝████╗  ██║██║   ██║   ██╔═══██╗██╔════╝
#    ███╔╝ ███████╗███████║█████╗  ██╔██╗ ██║██║   ██║   ██║   ██║█████╗  
#   ███╔╝  ╚════██║██╔══██║██╔══╝  ██║╚██╗██║╚██╗ ██╔╝   ██║   ██║██╔══╝  
#  ███████╗███████║██║  ██║███████╗██║ ╚████║ ╚████╔╝    ╚██████╔╝██║     
#  ╚══════╝╚══════╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═══╝  ╚═══╝      ╚═════╝ ╚═╝     
#                                                              
# ██╗  ██╗██╗  ██╗ ██████╗ ███████╗██╗   ██╗                   
# ██║ ██╔╝██║  ██║██╔═══██╗╚══███╔╝╚██╗ ██╔╝                   
# █████╔╝ ███████║██║   ██║  ███╔╝  ╚████╔╝                    
# ██╔═██╗ ██╔══██║██║   ██║ ███╔╝    ╚██╔╝                     
# ██║  ██╗██║  ██║╚██████╔╝███████╗   ██║                      
# ╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝   ╚═╝                   

# default applications
export TERMINAL='wezterm'
export BROWSER='zen'
export EDITOR='matn'

# XDG base directories
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"

# bin
export PATH="$HOME/.local/bin:$PATH"

# node.js
export NPM_CONFIG_CACHE="$XDG_DATA_HOME/npm"
export FNM_PATH="$XDG_DATA_HOME/fnm"
export PATH="$FNM_PATH:$PATH"

# Toolbox
export PATH="$XDG_DATA_HOME/JetBrains/Toolbox/scripts:$PATH"
. "$HOME/.cargo/env"
