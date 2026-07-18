#!/usr/bin/env bash
# ==============================================================================
# install_database.sh - Database: mariadb, postgres, sqlite3, redis-server.
# Author: Giannis Smyrnis
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT_DIR/helpers/main.sh"

log() {
  echo "[database] $*"
}

install_databases() {
  local -a packages=(mariadb-server postgresql sqlite3 redis-server)
  local -a missing=()
  local pkg

  for pkg in "${packages[@]}"; do
    if dpkg -s "$pkg" &>/dev/null; then
      log "$pkg already installed, skipping."
    else
      missing+=("$pkg")
    fi
  done

  if [[ "${#missing[@]}" -eq 0 ]]; then
    log "All databases already installed."
    return
  fi

  apt_install "${missing[@]}"
}

install_databases
