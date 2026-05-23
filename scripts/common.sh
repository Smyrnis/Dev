#!/usr/bin/env bash

detect_distro() {
  if command -v apt >/dev/null 2>&1; then
    echo "apt"
    return
  fi

  if command -v pacman >/dev/null 2>&1; then
    echo "pacman"
    return
  fi

  echo "unsupported"
}

require_supported_distro() {
  local distro
  distro="$(detect_distro)"

  if [[ "$distro" == "unsupported" ]]; then
    echo "Unsupported distro. This repo supports Ubuntu/Debian with apt and Arch with pacman." >&2
    return 1
  fi

  echo "$distro"
}

install_packages() {
  local distro="$1"
  shift

  case "$distro" in
    apt)
      sudo apt install -y "$@"
      ;;
    pacman)
      sudo pacman -S --needed --noconfirm "$@"
      ;;
    *)
      echo "Unsupported package manager: $distro" >&2
      return 1
      ;;
  esac
}

refresh_packages() {
  local distro="$1"

  case "$distro" in
    apt)
      sudo apt update -qq
      ;;
    pacman)
      sudo pacman -Sy --needed --noconfirm archlinux-keyring
      ;;
  esac
}

ensure_flatpak() {
  local distro="$1"

  if command -v flatpak >/dev/null 2>&1; then
    return
  fi

  install_packages "$distro" flatpak

  sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
}
