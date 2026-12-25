# Completion menu behaviour. compinit itself is run by Home Manager.

# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'

# Menu selection (tab to cycle through options)
zstyle ':completion:*' menu select

# Group completions by type
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
zstyle ':completion:*:corrections' format '%F{green}-- %d (errors: %e) --%f'
zstyle ':completion:*:messages' format '%F{purple}-- %d --%f'
zstyle ':completion:*:warnings' format '%F{red}-- no matches found --%f'

# Colors in completion menu (like ls)
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# Complete . and .. directories
zstyle ':completion:*' special-dirs true

# Cache completions for faster loading
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$XDG_CACHE_HOME/zsh/zcompcache"

# Complete commands after sudo/doas
zstyle ':completion::complete:*' gain-privileges 1

# Better process completion
zstyle ':completion:*:*:kill:*' menu yes select
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'

# SSH/SCP completion from known_hosts
zstyle ':completion:*:(ssh|scp|rsync):*' hosts off
zstyle ':completion:*:(ssh|scp|rsync):*' users off
