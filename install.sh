#!/usr/bin/env bash
# ==============================================================================
# install.sh - This is the starting point for the install.
# Author: Giannis Smyrnis
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ -r /etc/os-release ]]; then
  # shellcheck source=/dev/null
  . /etc/os-release
fi

if [[ "${ID:-}" != "ubuntu" ]]; then
  echo "[install] This installer only supports Ubuntu. Detected: ${ID:-unknown}" >&2
  exit 1
fi

exec bash "$SCRIPT_DIR/helpers/main.sh"
