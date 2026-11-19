# Every zsh, interactive or not, gets the same PATH as bash (see shell/path.sh).
[ -f "$HOME/dotfiles/shell/path.sh" ] && . "$HOME/dotfiles/shell/path.sh"

# Claude Code runs its commands in bash, not zsh (avoids zsh-only word-splitting and
# $path surprises). It has to be in the environment before Claude Code starts; setting
# it only in ~/.claude/settings.json "env" arrives too late to choose the shell.
export CLAUDE_CODE_SHELL=/usr/bin/bash
