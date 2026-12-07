#!/usr/bin/env bash
set -euo pipefail

WALLPAPER_DIR="$HOME/.config/hypr/wallpapers"
DEFAULT_BG="#0D0D0D"

if command -v swaybg >/dev/null 2>&1; then
    pkill -x swaybg >/dev/null 2>&1 || true

    FIRST_WALL="$(find "$WALLPAPER_DIR" -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' \) | sort | head -n 1)"

    if [[ -n "$FIRST_WALL" ]]; then
        swaybg -i "$FIRST_WALL" -m fill >/dev/null 2>&1 &
    else
        swaybg -c "$DEFAULT_BG" >/dev/null 2>&1 &
    fi
fi
