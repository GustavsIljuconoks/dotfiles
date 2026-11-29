# Environment variables and PATH.

# Keep PATH free of duplicates (this is what stops it growing on every `source`).
typeset -gU path PATH

path=(
  "$HOME/.local/bin"
  "$HOME/.bun/bin"
  "$HOME/.pi/agent/bin"
  $path
)

export BUN_INSTALL="$HOME/.bun"

# Preferred editor: vim over SSH, nvim locally.
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR=vim
else
  export EDITOR=nvim
fi
