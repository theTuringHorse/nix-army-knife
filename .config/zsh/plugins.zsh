## plugins (installed via pacman)
#
# Loaded lazily: the prompt is drawn first, then the plugins are sourced the
# moment zle goes idle waiting for input (same trick as romkatv/zsh-defer).
# Saves ~35 ms before the first prompt appears.

ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
ZSH_AUTOSUGGEST_MANUAL_REBIND=1   # don't re-wrap widgets on every precmd

_plugins_load() {
  local fd=$1
  zle -F $fd          # unregister handler
  exec {fd}<&-        # close the dummy fd
  local dir=/usr/share/zsh/plugins f
  f=$dir/zsh-autosuggestions/zsh-autosuggestions.zsh
  [[ -r $f ]] && source $f && _zsh_autosuggest_start
  # syntax highlighting must be last: it wraps existing widgets
  f=$dir/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  [[ -r $f ]] && source $f
  unfunction _plugins_load
  zle -R 2>/dev/null   # redraw so highlighting applies to anything already typed
}

if [[ -o zle ]]; then
  typeset -g _plugins_fd
  exec {_plugins_fd}< <(:)
  zle -F $_plugins_fd _plugins_load
  unset _plugins_fd
fi
