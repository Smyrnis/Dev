#!/usr/bin/env bash
# =============================================================================
# dev_install.sh — Main entrypoint for personal dev environment setup
# Author: Giannis Smyrnis
# =============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

# Source OS detection first
source "$ROOT_DIR/src/os_detection/os_detection.sh"

echo "============================================="
echo "  Dev Environment Installer"
echo "  Detected OS: $OS_ID ($OS_FAMILY)"
echo "============================================="
echo ""

# Validate supported OS
case "$OS_ID" in
  ubuntu|arch)
    echo "[✓] Supported OS: $OS_ID"
    ;;
  *)
    echo "[✗] Unsupported OS: $OS_ID"
    echo "    Supported: ubuntu (^26.04 LTS), arch (Hyprland)"
    exit 1
    ;;
esac

echo ""
echo "[1/4] Running base system setup..."
bash "$SCRIPT_DIR/starting.sh"

echo ""
echo "[2/4] Installing extra tools (docker, kubernetes, etc.)..."
bash "$SCRIPT_DIR/extra.sh"

echo ""
echo "[3/4] Installing applications (zed, dbeaver, etc.)..."
bash "$SCRIPT_DIR/application.sh"

echo ""
echo "[4/4] Initializing config files..."
bash "$ROOT_DIR/src/initialize_config/initialize_conf.sh"

echo ""
echo "============================================="
echo "  Setup complete! Restart your shell."
echo "============================================="