#!/usr/bin/env bash
# =============================================================================
# Editor stack: Zed + Neovim
# =============================================================================

set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

ok()  { echo -e "${GREEN}[editor]${NC} $1"; }
log() { echo -e "${BLUE}[editor]${NC} $1"; }

# =============================================================================
# Zed
# =============================================================================

if ! command -v zed &>/dev/null; then
  log "Installing Zed..."
  curl -f https://zed.dev/install.sh | sh
  ok "Zed installed"
else
  ok "Zed already installed"
fi

# =============================================================================
# Neovim
# =============================================================================

if ! command -v nvim &>/dev/null; then
  log "Installing Neovim (latest stable)..."
  # Install via tarball for latest stable (apt version is often outdated)
  NVIM_VERSION="v0.10.0"
  curl -LO "https://github.com/neovim/neovim/releases/download/${NVIM_VERSION}/nvim-linux64.tar.gz"
  sudo tar -C /opt -xzf nvim-linux64.tar.gz
  sudo ln -sf /opt/nvim-linux64/bin/nvim /usr/local/bin/nvim
  rm nvim-linux64.tar.gz
  ok "Neovim installed"
else
  ok "Neovim already installed"
fi

# Neovim dependencies
log "Installing Neovim dependencies..."
sudo apt install -y \
  ripgrep \
  fd-find \
  fzf \
  git \
  nodejs \
  npm

# LazyVim dependency: lazygit
if ! command -v lazygit &>/dev/null; then
  log "Installing lazygit..."
  LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | grep -Po '"tag_name": "v\K[^"]*')
  curl -Lo lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/latest/download/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz"
  tar xf lazygit.tar.gz lazygit
  sudo install lazygit /usr/local/bin
  rm lazygit lazygit.tar.gz
  ok "lazygit installed"
fi

ok "Editor stack ready"
