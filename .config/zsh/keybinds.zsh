## keybinds

# Use vi-style keys in completion menu
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'j' vi-down-line-or-history
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'l' vi-forward-char
bindkey -M menuselect '^[[Z' reverse-menu-complete # Undo in completion menu

# Edit command in $EDITOR with Ctrl+X Ctrl+E
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line

# Quick history substring search with Up/Down
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^P' up-line-or-beginning-search
bindkey '^N' down-line-or-beginning-search

bindkey -s '^[p' '^upin\n'       # Alt+P → pin
bindkey '^H' backward-kill-word   # Ctrl+Backspace (sends ^H) → delete word
bindkey -s '^o' '^uyz\n'
bindkey -s '^g' '^uzi\n'

# Ctrl+Enter (wezterm sends ESC+LF) → accept autosuggestion and run
_accept-suggestion-and-run() { zle autosuggest-accept 2>/dev/null; zle accept-line }
zle -N _accept-suggestion-and-run
bindkey '^[^J' _accept-suggestion-and-run
