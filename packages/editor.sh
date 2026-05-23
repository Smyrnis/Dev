#!/usr/bin/env bash
# =============================================================================
# Editor stack: Zed + Neovim
# =============================================================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../scripts/common.sh"
DISTRO="${1:-$(require_supported_distro)}"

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
  if [[ "$DISTRO" == "pacman" ]]; then
    install_packages "$DISTRO" zed
  else
    curl -f https://zed.dev/install.sh | sh
  fi
  ok "Zed installed"
else
  ok "Zed already installed"
fi

# =============================================================================
# Neovim
# =============================================================================

if ! command -v nvim &>/dev/null; then
  log "Installing Neovim..."
  install_packages "$DISTRO" neovim
  ok "Neovim installed"
else
  ok "Neovim already installed"
fi

# Neovim dependencies
log "Installing Neovim dependencies..."
if [[ "$DISTRO" == "pacman" ]]; then
  install_packages "$DISTRO" ripgrep fd fzf git nodejs npm
else
  install_packages "$DISTRO" ripgrep fd-find fzf git nodejs npm
fi

# LazyVim dependency: lazygit
if ! command -v lazygit &>/dev/null; then
  log "Installing lazygit..."
  if [[ "$DISTRO" == "pacman" ]]; then
    install_packages "$DISTRO" lazygit
  else
    LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | grep -Po '"tag_name": "v\K[^"]*')
    curl -Lo lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/latest/download/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz"
    tar xf lazygit.tar.gz lazygit
    sudo install lazygit /usr/local/bin
    rm lazygit lazygit.tar.gz
  fi
  ok "lazygit installed"
fi

ok "Editor stack ready"
