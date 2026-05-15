#!/usr/bin/env bash
set -e

echo "== Dotfiles setup starting =="

# -----------------------------
# Helpers
# -----------------------------
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

OS="$(uname)"

# -----------------------------
# Phase 1: Install system deps
# -----------------------------
if [[ "$OS" == "Darwin" ]]; then
    echo "-- macOS detected"

    if ! command_exists brew; then
        echo "Installing Homebrew..."
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    fi

    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

    brew update
    brew install \
        git curl zsh tmux neovim \
        ripgrep fd starship stow

elif [[ "$OS" == "Linux" ]]; then
    echo "-- Linux detected"

    sudo apt update
    sudo apt install -y \
        git curl unzip zsh tmux neovim \
        ripgrep fd-find gcc make stow lazygit

    # fd binary name fix (Ubuntu)
    if command_exists fdfind && ! command_exists fd; then
        sudo ln -sf "$(which fdfind)" /usr/local/bin/fd
    fi

    # Starship (not in apt)
    if ! command_exists starship; then
        curl -sS https://starship.rs/install.sh | sh
    fi
else
    echo "Unsupported OS: $OS"
    exit 1
fi

# -----------------------------
# Phase 2: Cleanup junk files
# -----------------------------
echo "-- Removing .DS_Store files"
find . -name ".DS_Store" -delete || true

# -----------------------------
# Phase 3: Backup existing configs
# -----------------------------
BACKUP="$HOME/config-backup-$(date +%Y%m%d-%H%M%S)"
echo "-- Backing up existing configs to $BACKUP"
mkdir -p "$BACKUP"

mv ~/.config "$BACKUP/" 2>/dev/null || true
mv ~/.zshrc ~/.tmux.conf "$BACKUP/" 2>/dev/null || true

# -----------------------------
# Phase 4: Stow dotfiles
# -----------------------------
echo "-- Stowing dotfiles"
cd "$(dirname "$0")"

stow nvim tmux ghostty starship zsh

# -----------------------------
# Phase 5: Default shell
# -----------------------------
if [[ "$SHELL" != *"zsh" ]]; then
    echo "-- Setting zsh as default shell"
    chsh -s "$(which zsh)"
fi

# -----------------------------
# Phase 6: tmux plugin manager
# -----------------------------
if [[ ! -d "$HOME/.tmux/plugins/tpm" ]]; then
    echo "-- Installing tmux TPM"
    git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
fi

# -----------------------------
# Phase 7: Final instructions
# -----------------------------
echo ""
echo "== Setup complete =="
echo ""
echo "Next steps:"
echo "  1) Restart your terminal (or run: exec zsh)"
echo "  2) Open tmux and press: Ctrl+b then I"
echo "  3) Open nvim and run: :Lazy sync"
echo "  4) Restart Ghostty"
echo ""
