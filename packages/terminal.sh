#!/usr/bin/env bash
# =============================================================================
# Terminal stack: Ghostty + zsh + oh-my-zsh + tmux
# =============================================================================

set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

ok()  { echo -e "${GREEN}[terminal]${NC} $1"; }
log() { echo -e "${BLUE}[terminal]${NC} $1"; }

# =============================================================================
# zsh
# =============================================================================

if ! command -v zsh &>/dev/null; then
  log "Installing zsh..."
  sudo apt install -y zsh
  ok "zsh installed"
else
  ok "zsh already installed"
fi

# Set zsh as default shell
if [[ "$SHELL" != "$(which zsh)" ]]; then
  log "Setting zsh as default shell..."
  chsh -s "$(which zsh)"
  ok "Default shell set to zsh (takes effect on next login)"
fi

# oh-my-zsh
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  log "Installing oh-my-zsh..."
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
  ok "oh-my-zsh installed"
else
  ok "oh-my-zsh already installed"
fi

# zsh-autosuggestions
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
if [[ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]]; then
  log "Installing zsh-autosuggestions..."
  git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
  ok "zsh-autosuggestions installed"
fi

# zsh-syntax-highlighting
if [[ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]]; then
  log "Installing zsh-syntax-highlighting..."
  git clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
  ok "zsh-syntax-highlighting installed"
fi

# =============================================================================
# tmux
# =============================================================================

if ! command -v tmux &>/dev/null; then
  log "Installing tmux..."
  sudo apt install -y tmux
  ok "tmux installed"
else
  ok "tmux already installed"
fi

# tmux plugin manager
if [[ ! -d "$HOME/.tmux/plugins/tpm" ]]; then
  log "Installing tmux plugin manager (tpm)..."
  git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
  ok "tpm installed — run prefix+I inside tmux to install plugins"
fi

# =============================================================================
# Ghostty
# =============================================================================

if ! command -v ghostty &>/dev/null; then
  log "Installing Ghostty..."
  # Ghostty installs via flatpak on Ubuntu
  if ! command -v flatpak &>/dev/null; then
    sudo apt install -y flatpak
    sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
  fi
  flatpak install -y flathub com.mitchellh.ghostty
  ok "Ghostty installed"
else
  ok "Ghostty already installed"
fi
