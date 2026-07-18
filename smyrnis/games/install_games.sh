#!/usr/bin/env bash
# ==============================================================================
# install_games.sh - Games: Steam (optional install (snap)).
# Author: Giannis Smyrnis
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT_DIR/helpers/main.sh"

log() {
  echo "[games] $*"
}

install_steam() {
  snap_install steam
}

install_steam
