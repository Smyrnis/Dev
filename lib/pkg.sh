#!/usr/bin/env bash

apt_update_once() {
  [[ -e "$STATE_DIR/apt-updated" ]] && return 0
  log "Updating the apt package index"
  run sudo apt-get update -qq
  touch "$STATE_DIR/apt-updated"
}

apt_mark_stale() {
  rm -f "$STATE_DIR/apt-updated"
}

apt_has() {
  dpkg -s "$1" &>/dev/null
}

install_apt() {
  local -a missing=()
  local pkg
  for pkg in "$@"; do
    if apt_has "$pkg"; then
      log "$pkg already installed"
    else
      missing+=("$pkg")
    fi
  done
  (( ${#missing[@]} )) || return 0
  apt_update_once
  run sudo apt-get install -y "${missing[@]}"
}

install_snap() {
  local name="$1"
  shift
  if snap list "$name" &>/dev/null; then
    log "$name (snap) already installed"
    return 0
  fi
  run sudo snap install "$name" "$@"
}

pacman_has() {
  command -v pacman &>/dev/null && pacman -Qq "$1" &>/dev/null
}

pacman_upgrade_once() {
  [[ -e "$STATE_DIR/pacman-synced" ]] && return 0
  log "Syncing and upgrading the system (pacman -Syu)"
  run sudo pacman -Syu --noconfirm
  touch "$STATE_DIR/pacman-synced"
}

missing_on_arch() {
  local pkg
  for pkg in "$@"; do
    if pacman_has "$pkg"; then
      log "$pkg already installed" >&2
    else
      echo "$pkg"
    fi
  done
}

install_pacman() {
  local -a missing
  mapfile -t missing < <(missing_on_arch "$@")
  (( ${#missing[@]} )) || return 0
  pacman_upgrade_once
  run sudo pacman -S --needed --noconfirm "${missing[@]}"
}

ensure_yay() {
  if command -v yay &>/dev/null || [[ -e "$STATE_DIR/yay-installed" ]]; then
    return 0
  fi
  log "Installing the yay AUR helper (yay-bin)"
  install_pacman git base-devel
  local build
  build="$(mktemp -d)"
  run git clone --depth 1 https://aur.archlinux.org/yay-bin.git "$build/yay-bin"
  run_sh "cd '$build/yay-bin' && makepkg -si --noconfirm"
  run rm -rf "$build"
  touch "$STATE_DIR/yay-installed"
}

install_aur() {
  local -a missing
  mapfile -t missing < <(missing_on_arch "$@")
  (( ${#missing[@]} )) || return 0
  pacman_upgrade_once
  ensure_yay
  run yay -S --needed --noconfirm "${missing[@]}"
}

install_spec() {
  local spec="$1" body
  local -a pkgs
  body="${spec#*:}"
  IFS=, read -ra pkgs <<<"$body"
  case "$spec" in
    -) log "Not available on $DISTRO, skipping" ;;
    apt:*) install_apt "${pkgs[@]}" ;;
    pacman:*) install_pacman "${pkgs[@]}" ;;
    aur:*) install_aur "${pkgs[@]}" ;;
    snap:*+classic) install_snap "${body%+classic}" --classic ;;
    snap:*) install_snap "$body" ;;
    fn:*)
      declare -F "$body" >/dev/null || die "Unknown installer function: $body"
      "$body"
      ;;
    *) die "Unknown install method: $spec" ;;
  esac
}

add_apt_repo() {
  local name="$1" key_url="$2" source_line="$3"
  local keyring="/etc/apt/keyrings/$name.gpg"
  log "Adding the $name apt repository"
  run sudo install -m 0755 -d /etc/apt/keyrings
  run_sh "curl -fsSL '$key_url' | gpg --dearmor | sudo tee '$keyring' >/dev/null"
  run sudo chmod a+r "$keyring"
  run_sh "echo '${source_line//\{keyring\}/$keyring}' | sudo tee /etc/apt/sources.list.d/$name.list >/dev/null"
  apt_mark_stale
}

install_from_apt_repo() {
  local name="$1" key_url="$2" source_line="$3"
  shift 3
  local pkg needs_install=0
  for pkg in "$@"; do
    apt_has "$pkg" || needs_install=1
  done
  if (( needs_install == 0 )); then
    log "$* already installed"
    return 0
  fi
  add_apt_repo "$name" "$key_url" "$source_line"
  install_apt "$@"
}

enable_service() {
  if systemctl is-enabled --quiet "$1" 2>/dev/null; then
    log "$1 already enabled"
    return 0
  fi
  run sudo systemctl enable --now "$1"
}
