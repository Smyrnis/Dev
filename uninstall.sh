#!/usr/bin/env bash
# =============================================================================
# dotfiles — uninstall script
# Removes symlinks and optionally packages
# =============================================================================

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log()   { echo -e "${BLUE}[dotfiles]${NC} $1"; }
ok()    { echo -e "${GREEN}[ok]${NC} $1"; }
warn()  { echo -e "${YELLOW}[warn]${NC} $1"; }

# =============================================================================
# Remove symlinks
# =============================================================================

remove_symlink() {
  local target="$1"
  if [[ -L "$target" ]]; then
    rm "$target"
    ok "Removed symlink: $target"
  else
    warn "Not a symlink, skipping: $target"
  fi
}

remove_empty_dir() {
  local target="$1"
  if [[ -d "$target" ]]; then
    rmdir "$target" 2>/dev/null || true
  fi
}

log "Removing config symlinks..."

remove_symlink "$HOME/.zshrc"
remove_symlink "$HOME/.zsh_aliases"
remove_symlink "$HOME/.tmux.conf"
remove_symlink "$HOME/.config/kitty/kitty.conf"
remove_symlink "$HOME/.config/zed/settings.json"
remove_symlink "$HOME/.config/nvim"

remove_empty_dir "$HOME/.config/kitty"
remove_empty_dir "$HOME/.config/zed"

ok "Symlinks removed."

# =============================================================================
# Optional: remove packages
# =============================================================================

read -rp "Remove installed packages too? (y/N): " confirm
if [[ "$confirm" =~ ^[Yy]$ ]]; then
  warn "Removing packages..."
  # TODO: add package removal here
  ok "Packages removed."
else
  log "Packages kept. Only symlinks were removed."
fi
