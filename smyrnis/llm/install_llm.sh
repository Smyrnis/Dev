#!/usr/bin/env bash
# ==============================================================================
# install_llm.sh - The llm provider: claude cli.
# Author: Giannis Smyrnis
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT_DIR/helpers/main.sh"

log() {
  echo "[llm] $*"
}

install_claude_cli() {
  if command -v claude &>/dev/null; then
    log "claude cli already installed, skipping."
    return
  fi
  log "Installing claude cli..."
  curl -fsSL https://claude.ai/install.sh | bash
}

install_claude_cli
