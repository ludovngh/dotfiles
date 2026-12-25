# Use vim keys in menu
zmodload zsh/complist
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'l' vi-forward-char
bindkey -M menuselect 'j' vi-down-line-or-history

# Shift+Tab to go backwards in menu
bindkey -M menuselect '^[[Z' reverse-menu-complete

# Up/Down search history for what is already typed
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

bindkey '^[[A' up-line-or-beginning-search    # Up arrow
bindkey '^[[B' down-line-or-beginning-search  # Down arrow
bindkey '^P' up-line-or-beginning-search      # Ctrl+P
bindkey '^N' down-line-or-beginning-search    # Ctrl+N

# Accept suggestion with Right arrow or End key
bindkey '^[[C' forward-char                   # Right arrow: accept one char
bindkey '^[[F' end-of-line                    # End: accept full suggestion

# Accept full suggestion with Ctrl+Space
bindkey '^ ' autosuggest-accept

# Partial accept with Ctrl+Right (accept word)
bindkey '^[[1;5C' forward-word

# Ctrl+U: Clear line before cursor
bindkey '^U' backward-kill-line

# Ctrl+K: Clear line after cursor
bindkey '^K' kill-line

# Ctrl+W: Delete word backwards
bindkey '^W' backward-kill-word

# Alt+Backspace: Delete word backwards (macOS friendly)
bindkey '^[^?' backward-kill-word

# Ctrl+A: Beginning of line
bindkey '^A' beginning-of-line

# Ctrl+E: End of line
bindkey '^E' end-of-line
