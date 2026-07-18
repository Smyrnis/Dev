#!/usr/bin/env bash
# ==============================================================================
# install_image.sh - Image manipulator: GIMP (optional install (snap)).
# Author: Giannis Smyrnis
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT_DIR/helpers/main.sh"

log() {
  echo "[image] $*"
}

install_gimp() {
  snap_install gimp
}

install_gimp
