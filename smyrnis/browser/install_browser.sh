#!/usr/bin/env bash
# ==============================================================================
# install_browser.sh - Browser: google-chrome.
# Author: Giannis Smyrnis
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT_DIR/helpers/main.sh"

log() {
  echo "[browser] $*"
}

install_google_chrome() {
  if command -v google-chrome &>/dev/null; then
    log "google-chrome already installed, skipping."
    return
  fi

  log "Adding the Google Chrome apt repo..."
  curl -fsSL https://dl.google.com/linux/linux_signing_key.pub \
    | sudo gpg --dearmor -o /etc/apt/trusted.gpg.d/google-chrome.gpg
  echo "deb [arch=amd64 signed-by=/etc/apt/trusted.gpg.d/google-chrome.gpg] https://dl.google.com/linux/chrome/deb/ stable main" \
    | sudo tee /etc/apt/sources.list.d/google-chrome.list >/dev/null

  APT_UPDATED=0
  apt_install google-chrome-stable
}

install_google_chrome
