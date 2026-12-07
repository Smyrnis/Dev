#!/usr/bin/env bash
set -euo pipefail

if ! command -v yay $>/dev/null; then
    echo "Yay is not installed . Please install yay first"
    exit 1
fi

AUR_APPS=(
    google-chrome
    zed
)

yay -S --needed "${AUR_APPS[@]}"

echo "AUR apps installation completed."
