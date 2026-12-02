# run commands

[ -n "${BASH_VERSION-}" ] && MYSHELL="bash"
[ -n "${ZSH_VERSION-}" ] && MYSHELL="zsh"
[ "$MYSHELL" = "zsh" ] && export RC="$ZDOTDIR/.zshrc"
[ "$MYSHELL" = "bash" ] && export RC=~/.bashrc
alias rc="source $RC"
alias es="$EDITOR $SHELLDOTDIR/auto/rc.sh && source $RC"
alias el="$EDITOR $SHELLDOTDIR/auto/rc.local.sh && source $RC"

# yazi cwd
function yz() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp" > /dev/null
}

## optional
# `command -v x >/dev/null` avoids a subshell fork per check
_has() { command -v "$1" >/dev/null 2>&1; }

# Cache the output of `<tool> init`-style commands; regenerate when the binary changes.
# usage: _cached_init <name> <cmd...>
_cached_init() {
	local name=$1; shift
	local bin cache="${XDG_CACHE_HOME:-$HOME/.cache}/shell-init/$name.$MYSHELL"
	bin=$(command -v "$1")
	if [ ! -s "$cache" ] || [ "$bin" -nt "$cache" ]; then
		mkdir -p "${cache%/*}"
		"$@" > "$cache" 2>/dev/null
	fi
	. "$cache"
}

_has thefuck  && _cached_init thefuck thefuck --alias fuck
_has eza      && alias ls="eza --icons=auto -1"
_has fzf      && _cached_init fzf fzf --$MYSHELL
_has starship && _cached_init starship starship init $MYSHELL
_has zoxide   && _cached_init zoxide zoxide init $MYSHELL && alias cd=z
_has direnv   && _cached_init direnv direnv hook $MYSHELL
unset -f _has _cached_init
