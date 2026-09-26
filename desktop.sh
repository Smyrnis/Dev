#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
for lib in common pkg list; do
  source "$ROOT_DIR/lib/$lib.sh"
done
for installer in "$ROOT_DIR"/lib/installers/*.sh; do
  source "$installer"
done

usage() {
  cat <<EOF
Usage: ./desktop.sh <gnome|hyprland> [options]

  gnome              GNOME Tweaks, User Themes extension and the Smyrnis theme (Ubuntu)
  hyprland           Hyprland extras for Arch (Hyprland itself comes from archinstall)

  --list             show what would be installed
  -n, --dry-run      print what would be done without changing anything
  -y, --yes          skip the confirmation question
  -h, --help         show this help
EOF
}

main() {
  local desktop="" list_only=0 assume_yes=0
  while (( $# )); do
    case "$1" in
      gnome | hyprland) desktop="$1" ;;
      --list) list_only=1 ;;
      -n | --dry-run) DRY_RUN=1 ;;
      -y | --yes) assume_yes=1 ;;
      -h | --help) usage; exit 0 ;;
      *) usage >&2; exit 1 ;;
    esac
    shift
  done
  [[ -n "$desktop" ]] || { usage >&2; exit 1; }

  DISTRO="$(detect_distro)"
  case "$desktop" in
    gnome) [[ "$DISTRO" == ubuntu ]] || die "The GNOME setup is for Ubuntu (detected: $DISTRO)" ;;
    hyprland) [[ "$DISTRO" == arch ]] || die "The Hyprland setup is for Arch (detected: $DISTRO)" ;;
  esac

  load_list "$ROOT_DIR/desktop/$desktop.list"
  if (( list_only )); then
    print_list
    exit 0
  fi

  select_by_ids "${CATEGORY_IDS[@]}"
  if [[ "$DRY_RUN" == 1 ]]; then
    log "Dry run: nothing will be changed"
  else
    confirm_plan "$assume_yes" || { log "Cancelled, nothing was changed."; exit 0; }
  fi
  require_not_root
  start_state
  start_sudo
  run_selected
}

main "$@"
