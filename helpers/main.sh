#!/usr/bin/env bash
# ==============================================================================
# main.sh - This is the file where all of the main things to run all of the
#           bash scripts. Shared helpers (log, apt_install, snap_install) plus
#           the top-level orchestrator that runs the visual chooser and
#           dispatches to each selected smyrnis/<category>/install_*.sh.
# Author: Giannis Smyrnis
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

APT_UPDATED=0

log() {
  echo "[main] $*"
}

# apt_install <pkg> [pkg...] - runs `apt-get update` once per process, then
# installs the given packages. Callers are expected to have already filtered
# out anything that's installed.
apt_install() {
  if [[ "$APT_UPDATED" -eq 0 ]]; then
    log "Updating apt package index..."
    sudo apt-get update -qq
    APT_UPDATED=1
  fi
  log "Installing (apt): $*"
  sudo apt-get install -y "$@"
}

# snap_install <name> [extra snap flags...] - skips if already installed.
snap_install() {
  local name="$1"
  shift
  if snap list "$name" &>/dev/null; then
    log "$name (snap) already installed, skipping."
    return
  fi
  log "Installing (snap): $name $*"
  sudo snap install "$name" "$@"
}

declare -A CATEGORY_SCRIPTS=(
  [basic]="smyrnis/basic/install_basic.sh"
  [video]="smyrnis/video/install_video.sh"
  [image]="smyrnis/image/install_image.sh"
  [games]="smyrnis/games/install_games.sh"
  [application]="smyrnis/application/install_application.sh"
  [language]="smyrnis/language/install_language.sh"
  [database]="smyrnis/database/install_database.sh"
  [llm]="smyrnis/llm/install_llm.sh"
  [container]="smyrnis/container/install_container.sh"
  [browser]="smyrnis/browser/install_browser.sh"
  [server]="smyrnis/server/install_server.sh"
  [ubuntu]="smyrnis/lnx_flavor/ubuntu/install_ubuntu.sh"
)

main() {
  log "Starting Smyrnis dev-env installer..."

  local raw_selection
  raw_selection="$(bash "$ROOT_DIR/helpers/visual.sh")"

  if [[ -z "$raw_selection" ]]; then
    log "Nothing selected, exiting."
    return
  fi

  local -a selection
  eval "selection=($raw_selection)"

  local tag script
  for tag in "${selection[@]}"; do
    if [[ "$tag" == "custome" ]]; then
      log "=== Running: custome ==="
      bash "$ROOT_DIR/helpers/set_up_costome.sh"
      bash "$ROOT_DIR/helpers/custome/make_kitty_main_terminal.sh"
      continue
    fi

    script="${CATEGORY_SCRIPTS[$tag]:-}"
    if [[ -z "$script" ]]; then
      log "Unknown category '$tag', skipping."
      continue
    fi

    log "=== Running: $tag ==="
    bash "$ROOT_DIR/$script"
  done

  log "All done."
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  main "$@"
fi
