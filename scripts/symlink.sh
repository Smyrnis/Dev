#!/usr/bin/env bash
# =============================================================================
# Symlink all configs to their correct locations
# Backs up existing files before overwriting
# =============================================================================

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

ok()   { echo -e "${GREEN}[symlink]${NC} $1"; }
warn() { echo -e "${YELLOW}[backup]${NC} $1"; }

# =============================================================================
# Helper: safely create a symlink
# - If target already exists and is NOT a symlink, backs it up first
# - If target is already the correct symlink, skips
# =============================================================================

safe_link() {
  local src="$1"   # file in dotfiles repo
  local dest="$2"  # where it should live on the system
  local backup

  # Create parent dir if it doesn't exist
  mkdir -p "$(dirname "$dest")"

  # If dest exists and is not already a symlink to src
  if [[ -e "$dest" && ! -L "$dest" ]]; then
    backup="$dest.bak.$(date +%Y%m%d%H%M%S)"
    warn "Backing up $dest -> $backup"
    mv "$dest" "$backup"
  fi

  # If already the right symlink, skip
  if [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]]; then
    ok "Already linked: $dest"
    return
  fi

  ln -sf "$src" "$dest"
  ok "$dest -> $src"
}

# =============================================================================
# zsh
# =============================================================================

safe_link "$DOTFILES_DIR/configs/zsh/.zshrc"       "$HOME/.zshrc"
safe_link "$DOTFILES_DIR/configs/zsh/.zsh_aliases"  "$HOME/.zsh_aliases"

# =============================================================================
# tmux
# =============================================================================

safe_link "$DOTFILES_DIR/configs/tmux/.tmux.conf"  "$HOME/.tmux.conf"

# =============================================================================
# ghostty
# =============================================================================

safe_link "$DOTFILES_DIR/configs/ghostty/config.ghostty"   "$HOME/.config/ghostty/config"

# =============================================================================
# zed
# =============================================================================

safe_link "$DOTFILES_DIR/configs/zed/settings.json" "$HOME/.config/zed/settings.json"

# =============================================================================
# neovim
# =============================================================================

safe_link "$DOTFILES_DIR/configs/nvim" "$HOME/.config/nvim"
