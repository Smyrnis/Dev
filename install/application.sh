#!/usr/bin/env bash
# =============================================================================
# application.sh — Install GUI applications: Zed, DBeaver, LocalSend,
#                  Ghostty, SourceGit
# Author: Giannis Smyrnis
# =============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

source "$ROOT_DIR/src/os_detection/os_detection.sh"

log() { echo "[application] $*"; }

# ── Zed Editor ────────────────────────────────────────────────────────────────
install_zed() {
  if command -v zed &>/dev/null; then
    log "Zed already installed, skipping."
    return
  fi

  log "Installing Zed editor..."
  curl -fsSL https://zed.dev/install.sh | sh
  log "Zed installed."
}

# ── Ghostty Terminal ──────────────────────────────────────────────────────────
install_ghostty_ubuntu() {
  if command -v ghostty &>/dev/null; then
    log "Ghostty already installed, skipping."
    return
  fi

  log "Installing Ghostty (Ubuntu)..."
  sudo apt-get install -y libgtk-4-dev libadwaita-1-dev git
  # Build from source (official method for Ubuntu)
  local build_dir="/tmp/ghostty-build"
  git clone https://github.com/ghostty-org/ghostty "$build_dir" --depth=1
  (cd "$build_dir" && zig build -p ~/.local -Doptimize=ReleaseFast)
  rm -rf "$build_dir"
  log "Ghostty installed to ~/.local/bin/ghostty"
}

install_ghostty_arch() {
  if command -v ghostty &>/dev/null; then
    log "Ghostty already installed, skipping."
    return
  fi

  log "Installing Ghostty (Arch)..."
  if command -v yay &>/dev/null; then
    yay -S --noconfirm ghostty
  else
    sudo pacman -S --noconfirm ghostty
  fi
}

# ── DBeaver ───────────────────────────────────────────────────────────────────
install_dbeaver_ubuntu() {
  if command -v dbeaver &>/dev/null; then
    log "DBeaver already installed, skipping."
    return
  fi

  log "Installing DBeaver (Ubuntu)..."
  wget -q "https://dbeaver.io/files/dbeaver-ce_latest_amd64.deb" -O /tmp/dbeaver.deb
  sudo apt-get install -y /tmp/dbeaver.deb
  rm /tmp/dbeaver.deb
}

install_dbeaver_arch() {
  if command -v dbeaver &>/dev/null; then
    log "DBeaver already installed, skipping."
    return
  fi

  log "Installing DBeaver (Arch)..."
  if command -v yay &>/dev/null; then
    yay -S --noconfirm dbeaver
  else
    sudo pacman -S --noconfirm dbeaver
  fi
}

# ── LocalSend ─────────────────────────────────────────────────────────────────
install_localsend_ubuntu() {
  if command -v localsend &>/dev/null || snap list localsend &>/dev/null 2>&1; then
    log "LocalSend already installed, skipping."
    return
  fi

  log "Installing LocalSend (Ubuntu)..."
  local version
  version=$(curl -fsSL https://api.github.com/repos/localsend/localsend/releases/latest \
    | jq -r '.tag_name' | sed 's/v//')
  wget -q \
    "https://github.com/localsend/localsend/releases/download/v${version}/LocalSend-${version}-linux-x86-64.deb" \
    -O /tmp/localsend.deb
  sudo apt-get install -y /tmp/localsend.deb
  rm /tmp/localsend.deb
}

install_localsend_arch() {
  if command -v localsend &>/dev/null; then
    log "LocalSend already installed, skipping."
    return
  fi

  log "Installing LocalSend (Arch)..."
  yay -S --noconfirm localsend-bin
}

# ── SourceGit ─────────────────────────────────────────────────────────────────
install_sourcegit() {
  if command -v sourcegit &>/dev/null; then
    log "SourceGit already installed, skipping."
    return
  fi

  log "Installing SourceGit..."
  local version
  version=$(curl -fsSL https://api.github.com/repos/sourcegit-scm/sourcegit/releases/latest \
    | jq -r '.tag_name')
  curl -fsSL \
    "https://github.com/sourcegit-scm/sourcegit/releases/download/${version}/sourcegit_${version#v}.linux.x86_64.tar.gz" \
    | sudo tar -xz -C /usr/local/bin
  sudo chmod +x /usr/local/bin/sourcegit
  log "SourceGit installed."
}

# ── Main ──────────────────────────────────────────────────────────────────────
install_zed

case "$OS_ID" in
  ubuntu)
    install_ghostty_ubuntu
    install_dbeaver_ubuntu
    install_localsend_ubuntu
    ;;
  arch)
    install_ghostty_arch
    install_dbeaver_arch
    install_localsend_arch
    ;;
esac

install_sourcegit

log "Applications installed."