#!/usr/bin/env bash

set -euo pipefail

DOTFILES_DIR="$HOME/.dotfiles"
REPO_URL="https://github.com/fjarmula/.dotfiles.git"

echo "Starting macOS environment setup..."

# 1. Install Homebrew if missing
if ! command -v brew &> /dev/null; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv 2>/dev/null || /usr/local/bin/brew shellenv)"
fi

# 2. Clone or update repository
if [ ! -d "$DOTFILES_DIR" ]; then
    echo "Cloning dotfiles repository..."
    git clone "$REPO_URL" "$DOTFILES_DIR"
else
    echo "Updating dotfiles repository..."
    git -C "$DOTFILES_DIR" pull --rebase origin main
fi

# 3. Install packages and apps
echo "Installing packages and apps..."
brew install \
    git \
    asdf \
    starship \
    zsh-autosuggestions \
    zsh-syntax-highlighting \
    zsh-autocomplete \
    fzf \
    ripgrep \
    bat \
    zoxide \
    fastfetch \
    uv \
    nvim \
    node \
    tree-sitter-cli

brew install --cask \
    ghostty \
    raycast \
    zed \
    font-jetbrains-mono-nerd-font \
    nikitabobko/tap/aerospace

# Free Cmd + Space for Raycast, preserving all other system shortcuts.
echo "Disabling the default Spotlight shortcut..."
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 64 \
    '<dict><key>enabled</key><false/><key>value</key><dict><key>parameters</key><array><integer>32</integer><integer>49</integer><integer>1048576</integer></array><key>type</key><string>standard</string></dict></dict>'

# 4. Link configuration files
echo "Creating symlinks..."

# Ensure ~/.config and ~/.config/zed directories exist
mkdir -p ~/.config ~/.config/zed

# Silence "Last login" message in terminal
touch ~/.hushlogin

# Delete default files/old links to avoid overwriting errors
rm -f ~/.zshrc ~/.config/starship.toml ~/.ideavimrc ~/.config/zed/settings.json ~/.config/zed/keymap.json
rm -rf ~/.config/nvim ~/.config/bat ~/.config/ghostty ~/.config/aerospace

# Create symlinks for configuration files
ln -sfn "$DOTFILES_DIR/.zshrc" ~/.zshrc
ln -sfn "$DOTFILES_DIR/.config/starship.toml" ~/.config/starship.toml
ln -sfn "$DOTFILES_DIR/.ideavimrc" ~/.ideavimrc
ln -sfn "$DOTFILES_DIR/.config/nvim" ~/.config/nvim
ln -sfn "$DOTFILES_DIR/.config/bat" ~/.config/bat
ln -sfn "$DOTFILES_DIR/.config/ghostty" ~/.config/ghostty
ln -sfn "$DOTFILES_DIR/.config/aerospace" ~/.config/aerospace
ln -sfn "$DOTFILES_DIR/.config/zed/settings.json" ~/.config/zed/settings.json
ln -sfn "$DOTFILES_DIR/.config/zed/keymap.json" ~/.config/zed/keymap.json

# 5. Restore Raycast hotkeys (encrypted import requires the export passphrase)
bash "$DOTFILES_DIR/raycast/restore.sh"

echo "Grant Raycast Accessibility access and finish the settings import in Raycast."
echo "Log out and back in if macOS still intercepts Cmd + Space for Spotlight."
echo "Setup completed successfully."
