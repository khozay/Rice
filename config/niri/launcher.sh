#!/usr/bin/env zsh

cmd=$(print -l ${(ok)commands} | fzf --layout=reverse)
[[ -n $cmd ]] && exec "$cmd"