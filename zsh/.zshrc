# Entry point. Stow links this to ~/.zshrc; the modules live in ~/.config/zsh
# (also stowed). Everything is split into modules; load order is explicit on purpose.
#
#   env.zsh          environment variables + PATH
#   os/<os>.zsh      per-OS tweaks (darwin.zsh, linux.zsh) - runs before oh-my-zsh
#   omz.zsh          oh-my-zsh settings, plugins, load
#   keybindings.zsh  zle widgets + key bindings
#   aliases.zsh      aliases
#   tools.zsh        prompt (starship), fzf, bun, nvm
#   local.zsh        machine-specific, NOT tracked in git

ZDOT="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"

# Plain top-level `source` on purpose: sourcing through a helper function would
# make `typeset`/`local` declarations (and oh-my-zsh internals) function-scoped.
source "$ZDOT/env.zsh"
case "$OSTYPE" in
  darwin*) source "$ZDOT/os/darwin.zsh" ;;
  linux*)  source "$ZDOT/os/linux.zsh" ;;
esac
source "$ZDOT/omz.zsh"
source "$ZDOT/keybindings.zsh"
source "$ZDOT/aliases.zsh"
source "$ZDOT/tools.zsh"
[[ -r "$ZDOT/local.zsh" ]] && source "$ZDOT/local.zsh"
