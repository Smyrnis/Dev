#!/usr/bin/env bash
# =============================================================================
# starting.sh — Base OS bootstrap: update, git, curl, zsh, fonts, etc.
# Author: Giannis Smyrnis
# =============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

source "$ROOT_DIR/src/os_detection/os_detection.sh"

log() { echo "[starting] $*"; }

# ── Ubuntu ──────────────────────────────────────────────────────────────────
install_ubuntu_base() {
  log "Updating package lists..."
  sudo apt-get update -y

  log "Upgrading existing packages..."
  sudo apt-get upgrade -y

  log "Installing base packages..."
  sudo apt-get install -y \
    git \
    curl \
    wget \
    unzip \
    zip \
    build-essential \
    zsh \
    ripgrep \
    fd-find \
    fzf \
    bat \
    eza \
    tmux \
    jq \
    htop \
    neofetch \
    fonts-jetbrains-mono \
    ca-certificates \
    gnupg \
    lsb-release \
    software-properties-common

  log "Installing Nerd Fonts (JetBrainsMono)..."
  _install_nerd_font "JetBrainsMono"

  log "Setting zsh as default shell..."
  chsh -s "$(which zsh)" "$USER" || true
}

# ── Arch ────────────────────────────────────────────────────────────────────
install_arch_base() {
  log "Updating system..."
  sudo pacman -Syu --noconfirm

  log "Installing base packages..."
  sudo pacman -S --noconfirm \
    git \
    curl \
    wget \
    unzip \
    zip \
    base-devel \
    zsh \
    ripgrep \
    fd \
    fzf \
    bat \
    eza \
    tmux \
    jq \
    htop \
    neofetch \
    ttf-jetbrains-mono-nerd \
    ca-certificates \
    gnupg

  # Install yay (AUR helper) if not present
  if ! command -v yay &>/dev/null; then
    log "Installing yay (AUR helper)..."
    git clone https://aur.archlinux.org/yay.git /tmp/yay
    (cd /tmp/yay && makepkg -si --noconfirm)
    rm -rf /tmp/yay
  fi

  log "Setting zsh as default shell..."
  chsh -s "$(which zsh)" "$USER" || true
}

# ── Shared: Nerd Font installer ──────────────────────────────────────────────
_install_nerd_font() {
  local font_name="$1"
  local fonts_dir="$HOME/.local/share/fonts"
  local version="v3.2.1"
  local url="https://github.com/ryanoasis/nerd-fonts/releases/download/${version}/${font_name}.zip"

  mkdir -p "$fonts_dir"
  wget -q "$url" -O "/tmp/${font_name}.zip"
  unzip -o -q "/tmp/${font_name}.zip" -d "$fonts_dir/${font_name}"
  rm -f "/tmp/${font_name}.zip"
  fc-cache -fv &>/dev/null
  log "Nerd Font '$font_name' installed."
}

# ── Oh My Zsh ───────────────────────────────────────────────────────────────
install_oh_my_zsh() {
  if [ ! -d "$HOME/.oh-my-zsh" ]; then
    log "Installing Oh My Zsh..."
    RUNZSH=no CHSH=no sh -c \
      "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
  else
    log "Oh My Zsh already installed, skipping."
  fi
}

# ── Tmux Plugin Manager ──────────────────────────────────────────────────────
install_tpm() {
  local tpm_dir="$HOME/.tmux/plugins/tpm"
  if [ ! -d "$tpm_dir" ]; then
    log "Installing tmux plugin manager (tpm)..."
    git clone https://github.com/tmux-plugins/tpm "$tpm_dir"
  else
    log "tpm already installed, skipping."
  fi
}

# ── Main ─────────────────────────────────────────────────────────────────────
case "$OS_ID" in
  ubuntu) install_ubuntu_base ;;
  arch)   install_arch_base ;;
esac

install_oh_my_zsh
install_tpm

log "Base setup done."