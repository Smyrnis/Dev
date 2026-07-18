#!/usr/bin/env bash
# ==============================================================================
# install_basic.sh - The basic tool: git, curl, wget, gh, gnupg, unzip, zip,
#                     build-essential (gcc, g++, make, libc6-dev, dpkg-dev).
# Author: Giannis Smyrnis
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT_DIR/helpers/main.sh"

log() {
  echo "[basic] $*"
}

install_basic_tools() {
  local -a packages=(git curl wget gh gnupg unzip zip build-essential)
  local -a missing=()
  local pkg

  for pkg in "${packages[@]}"; do
    if dpkg -s "$pkg" &>/dev/null; then
      log "$pkg already installed, skipping."
    else
      missing+=("$pkg")
    fi
  done

  if [[ "${#missing[@]}" -eq 0 ]]; then
    log "All basic tools already installed."
    return
  fi

  apt_install "${missing[@]}"
}

install_basic_tools
