#!/usr/bin/env bash
set -euo pipefail

install_yay() {
    echo "Installing base-devel and git..."
    sudo pacman -S --needed --noconfirm base-devel git
    
    local build_dir
    build_dir="$(mktemp -d)"
    trap 'rm -rf "$build_dir"' EXIT
    
    echo "Cloning yay from the AUR..."
    git clone https://aur.archlinux.org/yay.git "$build_dir/yay"
    
    echo "Building and installing yay..."
    (
        cd "$build_dir/yay"
        makepkg -si --needed
    )
}

if ! command -v yay &>/dev/null; then
    while true; do
        read -r -p "yay is not installed. Would you like to install and set it up now? [y/N]: " reply
        case "${reply,,}" in
            y|yes)
                install_yay
                break
                ;;
            n|no|"")
                echo "Skipping AUR installation because yay is not installed."
                exit 1
                ;;
            *)
                echo "Please answer yes (y) or no (n)."
                ;;
        esac
    done
fi

AUR_APPS=(
    google-chrome
    zed
)

yay -S --needed "${AUR_APPS[@]}"

echo "AUR apps installation completed."
