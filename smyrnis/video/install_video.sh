#!/usr/bin/env bash
# ==============================================================================
# install_video.sh - Video tool: vlc.
# Author: Giannis Smyrnis
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT_DIR/helpers/main.sh"

log() {
  echo "[video] $*"
}

install_vlc() {
  if command -v vlc &>/dev/null; then
    log "vlc already installed, skipping."
    return
  fi
  apt_install vlc
}

install_vlc
