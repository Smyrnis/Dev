#!/usr/bin/env bash
# =============================================================================
# os_detection.sh — Detect OS and export OS_ID / OS_FAMILY
# Source this file; do not execute directly.
# Author: Giannis Smyrnis
# =============================================================================

OS_ID=""
OS_FAMILY=""

if [ -f /etc/os-release ]; then
  # shellcheck source=/dev/null
  source /etc/os-release
  OS_ID="${ID:-unknown}"
  OS_FAMILY="${ID_LIKE:-$ID}"
elif command -v lsb_release &>/dev/null; then
  OS_ID=$(lsb_release -si | tr '[:upper:]' '[:lower:]')
  OS_FAMILY="$OS_ID"
else
  OS_ID="unknown"
  OS_FAMILY="unknown"
fi

# Normalize common aliases
case "$OS_ID" in
  ubuntu|debian|pop|linuxmint) OS_FAMILY="debian" ;;
  arch|manjaro|endeavouros)    OS_FAMILY="arch"   ;;
esac

export OS_ID
export OS_FAMILY