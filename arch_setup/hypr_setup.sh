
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

# Create configuration directory.
mkdir -p "$CONFIG_DIR"

# Make repository scripts executable.
if [[ -d "$REPO_DIR/scripts" ]]; then
    find "$REPO_DIR/scripts" -type f -name "*.sh" -exec chmod +x {} +
fi

# Link configuration directories.
for name in "${TARGETS[@]}"; do
    src="$REPO_DIR/$name"
    dest="$CONFIG_DIR/$name"

    # Skip missing directories.
    if [[ ! -d "$src" ]]; then
        echo "Missing $src - skipping."
        continue
    fi

    # Back up existing configurations.
    if [[ -e "$dest" || -L "$dest" ]]; then
        mkdir -p "$BACKUP_DIR"
        mv "$dest" "$BACKUP_DIR/$name"
        echo "Backed up $dest -> $BACKUP_DIR/$name"
    fi

    # Create symbolic link.
    ln -s "$src" "$dest"
    echo "Linked $dest -> $src"
done

echo
echo "Installation completed."
echo "Repository: $REPO_DIR"
echo "Config directory: $CONFIG_DIR"

if [[ -d "$BACKUP_DIR" ]]; then
    echo "Backups: $BACKUP_DIR"
fi
