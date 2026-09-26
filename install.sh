#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
for lib in common pkg list menu; do
  source "$ROOT_DIR/lib/$lib.sh"
done
for installer in "$ROOT_DIR"/lib/installers/*.sh; do
  source "$installer"
done

usage() {
  cat <<EOF
Usage: ./install.sh [options]

With no options an interactive menu lets you pick categories.

  --all              select every category (skips the menu)
  --only a,b,c       install only these categories
  --list             show categories and what each installs on this distro
  -n, --dry-run      print what would be done without changing anything
  -y, --yes          skip the confirmation question
  -h, --help         show this help

Desktop environments are installed separately with ./desktop.sh.
EOF
}

main() {
  local mode=menu only="" assume_yes=0
  while (( $# )); do
    case "$1" in
      --all) mode=all ;;
      --only) only="${2:?--only needs a list of categories}"; mode=only; shift ;;
      --only=*) only="${1#--only=}"; mode=only ;;
      --list) mode=list ;;
      -n | --dry-run) DRY_RUN=1 ;;
      -y | --yes) assume_yes=1 ;;
      -h | --help) usage; exit 0 ;;
      *) usage >&2; exit 1 ;;
    esac
    shift
  done

  DISTRO="$(detect_distro)"
  [[ "$DISTRO" == ubuntu || "$DISTRO" == arch ]] || die "Unsupported distribution: $DISTRO (Ubuntu and Arch only)"

  load_list "$ROOT_DIR/packages.list"

  case "$mode" in
    list) print_list; exit 0 ;;
    all) select_by_ids "${CATEGORY_IDS[@]}" ;;
    only)
      local -a ids
      IFS=', ' read -ra ids <<<"$only"
      select_by_ids "${ids[@]}"
      ;;
    menu)
      [[ -t 0 ]] || die "No terminal for the menu; use --all or --only"
      choose_categories || { log "Cancelled."; exit 0; }
      ;;
  esac

  if (( ${#SELECTED[@]} == 0 )); then
    log "Nothing selected."
    exit 0
  fi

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
