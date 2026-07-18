#!/usr/bin/env bash
# ==============================================================================
# install_server.sh - Web server: apache2.
# Author: Giannis Smyrnis
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT_DIR/helpers/main.sh"

log() {
  echo "[server] $*"
}

install_apache2() {
  if dpkg -s apache2 &>/dev/null; then
    log "apache2 already installed, skipping."
    return
  fi
  apt_install apache2
}

install_apache2
