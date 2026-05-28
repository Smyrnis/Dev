#!/usr/bin/env bash
# =============================================================================
# initialize_conf.sh — Symlink config files from repo into the right locations
# Author: Giannis Smyrnis
# =============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$(dirname "$SCRIPT_DIR")")"
CONFIGS_DIR="$ROOT_DIR/configs"

log()  { echo "[config] $*"; }
link() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    log "Backing up existing: $dst → ${dst}.bak"
    mv "$dst" "${dst}.bak"
  fi
  ln -sfn "$src" "$dst"
  log "Linked: $dst → $src"
}

# ── Ghostty ───────────────────────────────────────────────────────────────────
link "$CONFIGS_DIR/ghostty/config.ghostty" "$HOME/.config/ghostty/config"

# ── Zed ───────────────────────────────────────────────────────────────────────
link "$CONFIGS_DIR/zed/settings.json" "$HOME/.config/zed/settings.json"

# ── tmux ──────────────────────────────────────────────────────────────────────
link "$CONFIGS_DIR/tmux/.tmux.conf" "$HOME/.tmux.conf"

# ── Install tmux plugins (tpm must already be installed by starting.sh) ───────
if [ -f "$HOME/.tmux/plugins/tpm/tpm" ]; then
  log "Installing tmux plugins via tpm..."
  "$HOME/.tmux/plugins/tpm/bin/install_plugins" || true
fi

log "All configs initialized."