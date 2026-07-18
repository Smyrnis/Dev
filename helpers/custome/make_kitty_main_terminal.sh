#!/usr/bin/env bash
# ==============================================================================
# make_kitty_main_terminal.sh - Registers kitty as an x-terminal-emulator
#                                alternative and sets it as the default.
# Author: Giannis Smyrnis
# ==============================================================================
set -euo pipefail

log() {
  echo "[make_kitty_main_terminal] $*"
}

KITTY_BIN="$(command -v kitty || true)"

if [[ -z "$KITTY_BIN" ]]; then
  log "kitty is not installed, skipping."
  exit 0
fi

if [[ "$(update-alternatives --query x-terminal-emulator 2>/dev/null | awk -F': ' '/^Value:/ {print $2}')" == "$KITTY_BIN" ]]; then
  log "kitty is already the default terminal, skipping."
  exit 0
fi

log "Registering kitty as an x-terminal-emulator alternative..."
sudo update-alternatives --install /usr/bin/x-terminal-emulator x-terminal-emulator "$KITTY_BIN" 50

log "Setting kitty as the default terminal..."
sudo update-alternatives --set x-terminal-emulator "$KITTY_BIN"
