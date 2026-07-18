#!/usr/bin/env bash
# ==============================================================================
# install_language.sh - The language: rust, go (snap), python3, node.js.
# Author: Giannis Smyrnis
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT_DIR/helpers/main.sh"

log() {
  echo "[language] $*"
}

install_rust() {
  if command -v rustc &>/dev/null; then
    log "rust already installed, skipping."
    return
  fi
  log "Installing rust via rustup..."
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
}

install_go() {
  snap_install go --classic
}

install_python3() {
  if command -v python3 &>/dev/null; then
    log "python3 already installed, skipping."
    return
  fi
  apt_install python3
}

install_node() {
  if command -v node &>/dev/null; then
    log "node.js already installed, skipping."
    return
  fi
  apt_install nodejs npm
}

install_rust
install_go
install_python3
install_node
