#! /usr/bin/env bash

set -euo pipefail

echo "Updating system..."
sudo pacman -Syu

# Some of them are KDE releated apps.
PACMAN_APPS=(
    dolphine
    discord
    steam
    dbeaver
    ghostty
    openrgb
    gwenview
    haruna
    okular
    elisa
    spotify-launcher
)

TUI_APPS=(
    lazygit
    lazydocker
    trippy
)

DEV_TOOLS=(
    rust
    rust-analyzer
    rust-src
    base-devel
    clang
    lldb
    cmake
    pkgconf
    git
    docker
    docker-compose
    openssh
    nodejs
    npm
    tmux
)

OTHER_TOOLS=(
    wl-clipboard
)

FONTS=(
    ttf-hack
    ttf-jetbrains-mono-nerd
)

install_packages() {
    local available=()
    local missing=()
    
    for package in "$@"; do
        if pacman -Si "$package" &>/dev/null; then
            available+=("$package")
        else
            missing+=("$package")
        fi
    done
    
    if ((${#available[@]})); then
        sudo pacman -S --needed "${available[@]}"
    fi
    
    if ((${#missing[@]})); then
        echo "Not found in official repositorries: ${missing[*]}"
    fi
}

echo "Installing desktop applications..."
install_packages "${PACMAN_APPS[@]}"

echo "Installing TUI applications..."
install_packages "${TUI_APPS[@]}"

echo "Installing development tools..."
install_packages "${DEV_TOOLS[@]}"

echo "Installing other tools..."
install_packages "${OTHER_TOOLS[@]}"

echo "Installing fonts..."
install_packages "${FONTS[@]}"

echo "Pacman installtion completed."
echo "Notes : "
echo "For steam to work cause of 32bit applications need to enable miltilib repo in /etc/pacman.conf"
echo "For docker , need to add the user to the docker group , allowing non-root docker access"
echo "run : sudo usermod -aG docker "$USER""
