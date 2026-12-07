#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
BACKUP_DIR="$HOME/.config-backups/smyrnis-$(date +'%Y%m%d-%H%M%S')"

TARGETS=(
    hypr
    waybar
    rofi
    ghostty
    mako
    hyprlock
    hypridle
)

mkdir -p "$CONFIG_DIR"
chmod +x "$REPO_DIR/scripts/"*.sh 2>/dev/null || true

for name in "${TARGETS[@]}"; do
    src="$REPO_DIR/$name"
    dest="$CONFIG_DIR/$name"
    
    if [[ ! -d "$src" ]]; then
        echo "Missing $src - skipping."
        continue
    fi
    
    if [[ -e "$dest" || -L "$dest" ]]; then
        mkdir -p "$BACKUP_DIR"
        mv "$dest" "$BACKUP_DIR/$name"
        echo "Backed up $dest -> $BACKUP_DIR/$name"
    fi
    
    ln -s "$src" "$dest"
    echo "Linked $dest -> $src"
done

ln -sfn "$REPO_DIR/scripts" "$CONFIG_DIR/hypr/scripts"
ln -sfn "$REPO_DIR/wallpapers" "$CONFIG_DIR/hypr/wallpapers"

echo "DONE."
