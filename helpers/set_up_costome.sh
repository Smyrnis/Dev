#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

log() {
  echo "[set_up_costome] $*"
}

link() {
  local src="$1"
  local dst="$2"

  if [[ -L "$dst" && "$(readlink -f "$dst")" == "$(readlink -f "$src")" ]]; then
    log "$dst already linked, skipping."
    return
  fi

  mkdir -p "$(dirname "$dst")"

  if [[ -e "$dst" || -L "$dst" ]]; then
    log "Backing up existing $dst to $dst.bak"
    mv "$dst" "$dst.bak"
  fi

  log "Linking $dst -> $src"
  ln -sfn "$src" "$dst"
}

link "$ROOT_DIR/smyrnis/custome/kitty/kitty.conf" "$HOME/.config/kitty/kitty.conf"
link "$ROOT_DIR/smyrnis/custome/vscode/settings.json" "$HOME/.config/Code/User/settings.json"
