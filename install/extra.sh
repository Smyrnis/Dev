#!/usr/bin/env bash
# =============================================================================
# extra.sh — Extra dev tooling: Docker, Kubernetes, Terraform, etc.
# Author: Giannis Smyrnis
# =============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

source "$ROOT_DIR/src/os_detection/os_detection.sh"

log() { echo "[extra] $*"; }

# ── Docker ───────────────────────────────────────────────────────────────────
install_docker_ubuntu() {
  if command -v docker &>/dev/null; then
    log "Docker already installed, skipping."
    return
  fi

  log "Installing Docker..."
  sudo apt-get remove -y docker docker-engine docker.io containerd runc 2>/dev/null || true

  sudo install -m 0755 -d /etc/apt/keyrings
  curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
    | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
  sudo chmod a+r /etc/apt/keyrings/docker.gpg

  echo \
    "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
    https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" \
    | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

  sudo apt-get update -y
  sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

  sudo usermod -aG docker "$USER"
  log "Docker installed. Re-login for group changes."
}

install_docker_arch() {
  if command -v docker &>/dev/null; then
    log "Docker already installed, skipping."
    return
  fi

  log "Installing Docker (Arch)..."
  sudo pacman -S --noconfirm docker docker-compose
  sudo systemctl enable --now docker
  sudo usermod -aG docker "$USER"
}

# ── kubectl ───────────────────────────────────────────────────────────────────
install_kubectl() {
  if command -v kubectl &>/dev/null; then
    log "kubectl already installed, skipping."
    return
  fi

  log "Installing kubectl..."
  local version
  version=$(curl -fsSL https://dl.k8s.io/release/stable.txt)
  curl -fsSLo /tmp/kubectl \
    "https://dl.k8s.io/release/${version}/bin/linux/amd64/kubectl"
  sudo install -m 0755 /tmp/kubectl /usr/local/bin/kubectl
  rm /tmp/kubectl
  log "kubectl $version installed."
}

# ── k9s ──────────────────────────────────────────────────────────────────────
install_k9s() {
  if command -v k9s &>/dev/null; then
    log "k9s already installed, skipping."
    return
  fi

  log "Installing k9s..."
  local version
  version=$(curl -fsSL https://api.github.com/repos/derailed/k9s/releases/latest \
    | jq -r '.tag_name')
  curl -fsSL \
    "https://github.com/derailed/k9s/releases/download/${version}/k9s_Linux_amd64.tar.gz" \
    | sudo tar -xz -C /usr/local/bin k9s
  log "k9s $version installed."
}

# ── Helm ─────────────────────────────────────────────────────────────────────
install_helm() {
  if command -v helm &>/dev/null; then
    log "Helm already installed, skipping."
    return
  fi

  log "Installing Helm..."
  curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
}

# ── Lazygit ───────────────────────────────────────────────────────────────────
install_lazygit() {
  if command -v lazygit &>/dev/null; then
    log "lazygit already installed, skipping."
    return
  fi

  log "Installing lazygit..."
  local version
  version=$(curl -fsSL https://api.github.com/repos/jesseduffield/lazygit/releases/latest \
    | jq -r '.tag_name' | sed 's/v//')
  curl -fsSL \
    "https://github.com/jesseduffield/lazygit/releases/download/v${version}/lazygit_${version}_Linux_x86_64.tar.gz" \
    | sudo tar -xz -C /usr/local/bin lazygit
  log "lazygit $version installed."
}

# ── Main ──────────────────────────────────────────────────────────────────────
case "$OS_ID" in
  ubuntu) install_docker_ubuntu ;;
  arch)   install_docker_arch ;;
esac

install_kubectl
install_k9s
install_helm
install_lazygit

log "Extra tools done."