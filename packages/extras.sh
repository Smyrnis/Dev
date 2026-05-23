#!/usr/bin/env bash
# =============================================================================
# Extras: Discord, Spotify, Docker CLI, LocalSend
# =============================================================================

set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

ok()  { echo -e "${GREEN}[extras]${NC} $1"; }
log() { echo -e "${BLUE}[extras]${NC} $1"; }

# Ensure flatpak is available
ensure_flatpak() {
  if ! command -v flatpak &>/dev/null; then
    log "Installing flatpak..."
    sudo apt install -y flatpak
    sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
  fi
}

# =============================================================================
# Discord
# =============================================================================

if ! flatpak list 2>/dev/null | grep -q "com.discordapp.Discord"; then
  log "Installing Discord..."
  ensure_flatpak
  flatpak install -y flathub com.discordapp.Discord
  ok "Discord installed"
else
  ok "Discord already installed"
fi

# =============================================================================
# Spotify
# =============================================================================

if ! flatpak list 2>/dev/null | grep -q "com.spotify.Client"; then
  log "Installing Spotify..."
  ensure_flatpak
  flatpak install -y flathub com.spotify.Client
  ok "Spotify installed"
else
  ok "Spotify already installed"
fi

# =============================================================================
# Docker CLI only (no daemon, no desktop)
# =============================================================================

if ! command -v docker &>/dev/null; then
  log "Installing Docker CLI..."
  sudo apt install -y ca-certificates curl gnupg
  sudo install -m 0755 -d /etc/apt/keyrings
  curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
    sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
  sudo chmod a+r /etc/apt/keyrings/docker.gpg

  echo \
    "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
    https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
    sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

  sudo apt update -qq
  # CLI only — no docker-ce daemon, no desktop
  sudo apt install -y docker-ce-cli
  ok "Docker CLI installed"
else
  ok "Docker CLI already installed"
fi

# =============================================================================
# LocalSend
# =============================================================================

if ! flatpak list 2>/dev/null | grep -q "org.localsend.LocalSend"; then
  log "Installing LocalSend..."
  ensure_flatpak
  flatpak install -y flathub org.localsend.LocalSend
  ok "LocalSend installed"

  # Open firewall port for LocalSend discovery
  if command -v ufw &>/dev/null; then
    sudo ufw allow 53317 2>/dev/null && ok "ufw: port 53317 opened"
  fi
else
  ok "LocalSend already installed"
fi

ok "Extras done"
