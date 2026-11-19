# PATH for every shell on this machine: zsh (sourced from .zshenv) and bash (sourced
# from .bashrc, above its interactive-only guard), including the non-interactive bash
# that Claude Code runs commands in. Plain POSIX sh, so both shells can source it.
# Entries are only added once, and empty ones are skipped (an empty PATH entry means
# "the current directory").

_path_prepend() { [ -n "$1" ] && case ":$PATH:" in *":$1:"*) ;; *) PATH="$1${PATH:+:$PATH}" ;; esac; }
_path_append()  { [ -n "$1" ] && case ":$PATH:" in *":$1:"*) ;; *) PATH="${PATH:+$PATH:}$1" ;; esac; }

export ENCORE_INSTALL="$HOME/.encore"
_path_prepend "$ENCORE_INSTALL/bin"

_path_prepend "$HOME/.local/bin"

if command -v go >/dev/null 2>&1; then
  _path_append "$(go env GOBIN)"
  _path_append "$(go env GOPATH)/bin"
fi

export PATH
unset -f _path_prepend _path_append
