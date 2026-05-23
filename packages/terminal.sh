#!/usr/bin/env bash
# =============================================================================
# Terminal stack: Ghostty + zsh + oh-my-zsh + tmux
# =============================================================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../scripts/common.sh"
DISTRO="${1:-$(require_supported_distro)}"

GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

ok()  { echo -e "${GREEN}[terminal]${NC} $1"; }
log() { echo -e "${BLUE}[terminal]${NC} $1"; }

install_ghostty() {
  if [[ "$DISTRO" == "pacman" ]]; then
    install_packages "$DISTRO" ghostty
    return
  fi

  if apt-cache show ghostty >/dev/null 2>&1; then
    install_packages "$DISTRO" ghostty
    return
  fi

  log "Ghostty is not available from apt; using the Ubuntu package installer..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/mkasberg/ghostty-ubuntu/HEAD/install.sh)"
}

set_ghostty_default_terminal() {
  local ghostty_bin
  local terminals_file="$HOME/.config/ubuntu-xdg-terminals.list"
  local desktop_id="com.mitchellh.ghostty.desktop"

  ghostty_bin="$(command -v ghostty || true)"
  if [[ -z "$ghostty_bin" ]]; then
    log "Ghostty command was not found; skipping default terminal setup"
    return
  fi

  if command -v update-alternatives >/dev/null 2>&1; then
    sudo update-alternatives --install /usr/bin/x-terminal-emulator x-terminal-emulator "$ghostty_bin" 80
    sudo update-alternatives --set x-terminal-emulator "$ghostty_bin"
  fi

  if command -v gsettings >/dev/null 2>&1; then
    gsettings set org.gnome.desktop.default-applications.terminal exec "$ghostty_bin" 2>/dev/null || true
    gsettings set org.gnome.desktop.default-applications.terminal exec-arg "" 2>/dev/null || true
  fi

  if [[ "$DISTRO" == "apt" ]]; then
    mkdir -p "$(dirname "$terminals_file")"

    if [[ -f "$terminals_file" ]]; then
      grep -v -E '^(com\.mitchellh\.ghostty\.desktop|org\.gnome\.Ptyxis\.desktop)' "$terminals_file" > "$terminals_file.tmp" || true
      {
        echo "$desktop_id"
        cat "$terminals_file.tmp"
      } > "$terminals_file"
      rm -f "$terminals_file.tmp"
    else
      echo "$desktop_id" > "$terminals_file"
    fi
  fi

  ok "Ghostty set as default terminal"
}

remove_ptyxis_on_ubuntu() {
  if [[ "$DISTRO" != "apt" ]]; then
    return
  fi

  if dpkg-query -W -f='${Status}' ptyxis 2>/dev/null | grep -q "install ok installed"; then
    log "Removing Ptyxis..."
    sudo apt purge -y ptyxis
    ok "Ptyxis removed"
  else
    ok "Ptyxis not installed"
  fi
}

# =============================================================================
# zsh
# =============================================================================

if ! command -v zsh &>/dev/null; then
  log "Installing zsh..."
  install_packages "$DISTRO" zsh
  ok "zsh installed"
else
  ok "zsh already installed"
fi

# Set zsh as default shell
if [[ "$SHELL" != "$(which zsh)" ]]; then
  log "Setting zsh as default shell..."
  chsh -s "$(which zsh)"
  ok "Default shell set to zsh (takes effect on next login)"
fi

# oh-my-zsh
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  log "Installing oh-my-zsh..."
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
  ok "oh-my-zsh installed"
else
  ok "oh-my-zsh already installed"
fi

# zsh-autosuggestions
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
if [[ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]]; then
  log "Installing zsh-autosuggestions..."
  git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
  ok "zsh-autosuggestions installed"
fi

# zsh-syntax-highlighting
if [[ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]]; then
  log "Installing zsh-syntax-highlighting..."
  git clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
  ok "zsh-syntax-highlighting installed"
fi

# =============================================================================
# tmux
# =============================================================================

if ! command -v tmux &>/dev/null; then
  log "Installing tmux..."
  install_packages "$DISTRO" tmux
  ok "tmux installed"
else
  ok "tmux already installed"
fi

# tmux plugin manager
if [[ ! -d "$HOME/.tmux/plugins/tpm" ]]; then
  log "Installing tmux plugin manager (tpm)..."
  git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
  ok "tpm installed — run prefix+I inside tmux to install plugins"
fi

# =============================================================================
# Ghostty
# =============================================================================

if ! command -v ghostty &>/dev/null; then
  log "Installing Ghostty..."
  install_ghostty
  ok "Ghostty installed"
else
  ok "Ghostty already installed"
fi

set_ghostty_default_terminal
remove_ptyxis_on_ubuntu
