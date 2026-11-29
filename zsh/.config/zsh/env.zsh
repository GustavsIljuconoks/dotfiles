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
