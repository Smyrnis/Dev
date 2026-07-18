#!/usr/bin/env bash
# ==============================================================================
# install_ubuntu.sh - Ubuntu packages: tweaks (gnome-tweaks).
# Author: Giannis Smyrnis
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT_DIR/helpers/main.sh"

log() {
  echo "[ubuntu] $*"
}

install_gnome_tweaks() {
  if dpkg -s gnome-tweaks &>/dev/null; then
    log "gnome-tweaks already installed, skipping."
    return
  fi
  apt_install gnome-tweaks
}

install_gnome_tweaks
