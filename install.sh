#!/usr/bin/env bash
# =============================================================================
# dotfiles — master install script
# =============================================================================

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DOTFILES_DIR/scripts/common.sh"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log()    { echo -e "${BLUE}[dotfiles]${NC} $1"; }
ok()     { echo -e "${GREEN}[ok]${NC} $1"; }
warn()   { echo -e "${YELLOW}[warn]${NC} $1"; }
error()  { echo -e "${RED}[error]${NC} $1"; exit 1; }

# =============================================================================
# System check
# =============================================================================

if [[ "$OSTYPE" != "linux-gnu"* ]]; then
  error "This script is for Linux only."
fi

log "Starting dotfiles install..."
log "Dotfiles dir: $DOTFILES_DIR"

DISTRO="$(require_supported_distro)"
log "Detected package manager: $DISTRO"

# Refresh package metadata once.
refresh_packages "$DISTRO"

log "Installing bootstrap tools..."
install_packages "$DISTRO" curl git tar gzip

# =============================================================================
# Run package installs
# =============================================================================

log "Installing terminal stack..."
bash "$DOTFILES_DIR/packages/terminal.sh" "$DISTRO"

log "Installing editor stack..."
bash "$DOTFILES_DIR/packages/editor.sh" "$DISTRO"

log "Installing extras..."
bash "$DOTFILES_DIR/packages/extras.sh" "$DISTRO"

# =============================================================================
# Symlink all configs
# =============================================================================

log "Symlinking configs..."
bash "$DOTFILES_DIR/scripts/symlink.sh"

ok "All done! Restart your terminal."
