
#!/usr/bin/env bash
set -euo pipefail

# Install required packages 
sudo pacman -S --needed \
    mako \
    waybar \
    rofi \
    hyprlock \
    hypridle \
    grim \
    slurp \
    wl-clipboard \
    cliphist \
    brightnessctl \
    playerctl \
    xdg-desktop-portal-hyprland \
    hyprpolkitagent

# Repository paths
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
BACKUP_DIR="$HOME/.config-backups/hypr-$(date +'%Y%m%d-%H%M%S')"

# Configurations to install
TARGETS=(
    hypr
    waybar
    rofi
    mako
    hyprlock
    hypridle
)

# Create configuration directory
mkdir -p "$CONFIG_DIR"

echo "Setting up Hyprland configurations..."
echo "Repository: $REPO_DIR"
echo

# Make scripts executable
if [[ -d "$REPO_DIR/scripts" ]]; then
    find "$REPO_DIR/scripts" -type f -name "*.sh" -exec chmod +x {} +
fi

# Install configurations
for name in "${TARGETS[@]}"; do
    src="$REPO_DIR/$name"
    dest="$CONFIG_DIR/$name"

    # Check source directory
    if [[ ! -d "$src" ]]; then
        echo "Missing source: $src - skipping."
        continue
    fi

    # Back up existing configuration
    if [[ -e "$dest" || -L "$dest" ]]; then
        mkdir -p "$BACKUP_DIR"
        mv "$dest" "$BACKUP_DIR/$name"
        echo "Backed up: $dest"
    fi

    # Create symbolic link
    ln -s "$src" "$dest"
    echo "Linked: $dest -> $src"
done

echo
echo "Hyprland setup completed."

if [[ -d "$BACKUP_DIR" ]]; then
    echo "Backups saved to: $BACKUP_DIR"
fi
