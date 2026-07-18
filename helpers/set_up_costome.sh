#!/usr/bin/env bash
# ==============================================================================
# set_up_costome.sh - This is the file that adds the customes to the correct
#                      path. Symlinks everything under smyrnis/custome/ into
#                      its real config location, backing up anything real
#                      that's already there.
# Author: Giannis Smyrnis
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

log() {
  echo "[set_up_costome] $*"
}

# link <src> <dst> - symlinks src at dst, backing up a pre-existing real
# file/dir at dst to dst.bak first. No-ops if dst already points at src.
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
