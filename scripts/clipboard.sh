#!/usr/bin/env bash
set -euo pipefail

cliphist list | rofi -dmenu -p "CLIP" | cliphist decode | wl-copy
