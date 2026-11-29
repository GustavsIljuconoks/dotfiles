# macOS only. Runs before oh-my-zsh.

extra_plugins+=(macos)
zstyle :omz:plugins:iterm2 shell-integration yes

# VS Code `code` CLI
path+=("/Applications/Visual Studio Code.app/Contents/Resources/app/bin")

# Herd (PHP + nvm)
herd_support="$HOME/Library/Application Support/Herd"
if [[ -d $herd_support ]]; then
  path=("$herd_support/bin" $path)
  export NVM_DIR="$herd_support/config/nvm"
  export HERD_PHP_83_INI_SCAN_DIR="$herd_support/config/php/83/"
  export HERD_PHP_82_INI_SCAN_DIR="$herd_support/config/php/82/"
  export HERD_PHP_81_INI_SCAN_DIR="$herd_support/config/php/81/"
fi
unset herd_support

herd_zshrc=/Applications/Herd.app/Contents/Resources/config/shell/zshrc.zsh
if [[ -f $herd_zshrc ]]; then builtin source "$herd_zshrc"; fi
unset herd_zshrc

if [[ -f ~/.iterm2_shell_integration.zsh ]]; then source ~/.iterm2_shell_integration.zsh; fi
