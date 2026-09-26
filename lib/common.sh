#!/usr/bin/env bash

SMYRNIS_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export SMYRNIS_ROOT
DRY_RUN="${DRY_RUN:-0}"
LOG_TAG="${LOG_TAG:-smyrnis}"
STATE_DIR="${STATE_DIR:-}"

log() {
  printf '\033[1;34m[%s]\033[0m %s\n' "$LOG_TAG" "$*"
}

warn() {
  printf '\033[1;33m[%s]\033[0m %s\n' "$LOG_TAG" "$*" >&2
}

die() {
  printf '\033[1;31m[%s]\033[0m %s\n' "$LOG_TAG" "$*" >&2
  exit 1
}

run() {
  if [[ "$DRY_RUN" == 1 ]]; then
    printf '    would run: %s\n' "$*"
    return 0
  fi
  "$@"
}

run_sh() {
  if [[ "$DRY_RUN" == 1 ]]; then
    printf '    would run: %s\n' "$1"
    return 0
  fi
  bash -c "set -euo pipefail; $1"
}

detect_distro() {
  if [[ -n "${SMYRNIS_DISTRO:-}" ]]; then
    echo "$SMYRNIS_DISTRO"
    return
  fi
  local id="" id_like=""
  if [[ -r /etc/os-release ]]; then
    id="$(. /etc/os-release && echo "${ID:-}")"
    id_like="$(. /etc/os-release && echo "${ID_LIKE:-}")"
  fi
  case " $id $id_like " in
    *" ubuntu "*) echo ubuntu ;;
    *" arch "*) echo arch ;;
    *) echo unknown ;;
  esac
}

require_not_root() {
  if [[ "$EUID" -eq 0 ]]; then
    die "Run this as your normal user, not root. It will ask for sudo when needed."
  fi
}

start_sudo() {
  [[ "$DRY_RUN" == 1 ]] && return 0
  log "Asking for your sudo password once for the whole run"
  sudo -v || die "sudo is required"
  local parent="$$"
  (
    while kill -0 "$parent" 2>/dev/null; do
      sudo -n true 2>/dev/null
      sleep 50
    done
  ) &
}

start_state() {
  STATE_DIR="$(mktemp -d)"
  trap 'rm -rf "$STATE_DIR"' EXIT
}

link_config() {
  local src="$1" dst="$2"
  if [[ ! -e "$src" ]]; then
    warn "Missing $src, not linking $dst"
    return 1
  fi
  if [[ -L "$dst" && "$(readlink -f "$dst")" == "$(readlink -f "$src")" ]]; then
    log "$dst already linked"
    return 0
  fi
  run mkdir -p "$(dirname "$dst")"
  if [[ -e "$dst" || -L "$dst" ]]; then
    local backup
    backup="$dst.bak.$(date +%Y%m%d%H%M%S)"
    log "Backing up $dst to $backup"
    run mv "$dst" "$backup"
  fi
  log "Linking $dst -> $src"
  run ln -sfn "$src" "$dst"
}
