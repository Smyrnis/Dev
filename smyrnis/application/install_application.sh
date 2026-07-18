#!/usr/bin/env bash
# ==============================================================================
# install_application.sh - The application: vscode, sourcegit, dbeaver,
#                           localsend, kitty, spotify, htop.
# Author: Giannis Smyrnis
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT_DIR/helpers/main.sh"

log() {
  echo "[application] $*"
}

install_vscode() {
  if command -v code &>/dev/null; then
    log "vscode already installed, skipping."
    return
  fi
  log "Adding the Microsoft apt repo for vscode..."
  wget -qO- https://packages.microsoft.com/keys/microsoft.asc \
    | gpg --dearmor \
    | sudo tee /etc/apt/trusted.gpg.d/packages.microsoft.gpg >/dev/null
  echo "deb [arch=amd64 signed-by=/etc/apt/trusted.gpg.d/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" \
    | sudo tee /etc/apt/sources.list.d/vscode.list >/dev/null
  APT_UPDATED=0
  apt_install code
}

install_spotify() {
  if command -v spotify &>/dev/null; then
    log "spotify already installed, skipping."
    return
  fi
  log "Adding the Spotify apt repo..."
  curl -fsSL https://download.spotify.com/debian/pubkey_6224F9941A8AA6D1.gpg \
    | sudo gpg --dearmor -o /etc/apt/trusted.gpg.d/spotify.gpg
  echo "deb https://repository.spotify.com stable non-free" \
    | sudo tee /etc/apt/sources.list.d/spotify.list >/dev/null
  APT_UPDATED=0
  apt_install spotify-client
}

install_apt_app() {
  local name="$1"
  local pkg="${2:-$1}"
  if command -v "$name" &>/dev/null; then
    log "$name already installed, skipping."
    return
  fi
  apt_install "$pkg"
}

install_localsend() {
  snap_install localsend
}

install_vscode
install_apt_app sourcegit
install_apt_app dbeaver dbeaver-ce
install_apt_app kitty
install_spotify
install_apt_app htop
install_localsend
