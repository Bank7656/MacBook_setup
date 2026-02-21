#!/usr/bin/env bash
set -e

# --------------------------------------------------
# 1. Xcode Command Line Tools
# --------------------------------------------------

# Install Xcode Command Line Tools
if ! xcode-select -p &>/dev/null; then
  echo "Installing Xcode Command Line Tools"
  xcode-select --install
  echo "Please re-run this script after installation completes."
  exit 1
fi

# --------------------------------------------------
# 2. Homebrew
# --------------------------------------------------

# Install Homebrew
if ! command -v brew &>/dev/null; then
  echo "Installing Homebrew"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  
  # Add brew to PATH
  if [[ -d "/opt/homebrew/bin" ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  fi

  # Persist for future shells (Zsh / Oh My Zsh)
  if ! grep -q 'brew shellenv' "$HOME/.zprofile" 2>/dev/null; then
    echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> "$HOME/.zprofile"
  fi
fi


echo "Updating Homebrew"
brew update


# --------------------------------------------------
# 3. Core CLI Tools
# --------------------------------------------------


# Essential
brew install neovim git tmux btop wget

# CLI Tools
brew install fastfetch tree fzf

# Upgrade commands
brew install bat eza

# Development Tools
brew install git lazygit python node cmake cmake-docs

# --------------------------------------------------
# 4. Fonts & Terminal
# --------------------------------------------------

# Fonts
brew install --cask font-jetbrains-mono 

# Terminal
brew install --cask ghostty

# --------------------------------------------------
# 5. Oh My Zsh
# --------------------------------------------------

# Install Oh-my-zsh
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "Installing Oh My Zsh"
  RUNZSH=no CHSH=n sh -c \
  "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# --------------------------------------------------
# 6. UV (Fast Python Package Manager)
# --------------------------------------------------

if ! command -v uv &>/dev/null; then
  echo "Installing UV"
  curl -LsSf https://astral.sh/uv/install.sh | sh
fi

if [[ -d "$HOME/.local/bin" ]]; then
  export PATH="$HOME/.local/bin:$PATH"
fi

# --------------------------------------------------
# 7. Cleanup
# --------------------------------------------------
brew cleanup

echo "Setup complete!"
echo "Please restart your terminal or run: exec zsh"
