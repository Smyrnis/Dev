#!/usr/bin/env bash
set -euo pipefail

MODE="${1:-area}"
SAVE_DIR="${XDG_PICTURES_DIR:-$HOME/Pictures}/Screenshots"
mkdir -p "$SAVE_DIR"

FILE="$SAVE_DIR/$(date +'%Y-%m-%d_%H-%M-%S').png"

case "$MODE" in
    area)
        GEOM="$(slurp -d -b '#0D0D0D88' -c '#7CDB9BFF' -s '#7CDB9B22')"
        grim -g "$GEOM" "$FILE"
        ;;
    full)
        grim "$FILE"
        ;;
    window)
        GEOM="$(hyprctl -j activewindow | jq -r '"\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])"')"
        grim -g "$GEOM" "$FILE"
        ;;
    *)
        echo "Usage: $0 {area|full|window}" >&2
        exit 1
        ;;
esac

wl-copy < "$FILE"
notify-send "Screenshot Saved" "$FILE (copied to clipboard)"
