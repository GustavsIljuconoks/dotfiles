# oh-my-zsh. All settings must be set BEFORE `source oh-my-zsh.sh`.

export ZSH="$HOME/.oh-my-zsh"

# Prompt comes from starship (see tools.zsh), so no omz theme.
ZSH_THEME=""

DISABLE_UPDATE_PROMPT="true"
DISABLE_AUTO_TITLE="true"
ENABLE_CORRECTION="true"

# os/*.zsh can add plugins by appending to `extra_plugins` (e.g. macos on darwin).
# zsh-syntax-highlighting must stay last.
plugins=(
  git
  vscode
  sudo
  $extra_plugins
  zsh-autosuggestions
  zsh-syntax-highlighting
)

if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  source "$ZSH/oh-my-zsh.sh"
else
  print -u2 "zshrc: oh-my-zsh not found at $ZSH"
fi
