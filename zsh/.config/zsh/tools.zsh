# Third-party tools. Every block is guarded, so a missing tool never errors.

# Prompt. Config is ~/.config/starship.toml (stowed from starship/).
(( $+commands[starship] )) && eval "$(starship init zsh)"

# fzf: newer versions ship `fzf --zsh`; Debian/Ubuntu 0.44 ships example files instead.
if (( $+commands[fzf] )); then
  if fzf --zsh >/dev/null 2>&1; then
    source <(fzf --zsh)
  elif [[ -r /usr/share/doc/fzf/examples/key-bindings.zsh ]]; then
    source /usr/share/doc/fzf/examples/key-bindings.zsh
    source /usr/share/doc/fzf/examples/completion.zsh
  elif [[ -r ~/.fzf.zsh ]]; then
    source ~/.fzf.zsh
  fi
fi

# bun completions
[[ -s "$BUN_INSTALL/_bun" ]] && source "$BUN_INSTALL/_bun"

# nvm (if NVM_DIR was set by an os/*.zsh file or by you in local.zsh)
[[ -n $NVM_DIR && -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
