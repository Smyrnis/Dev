#!/usr/bin/env bash

describe_fn steam_arch "install steam (needs the multilib repository enabled in /etc/pacman.conf)"

steam_arch() {
  if ! grep -q '^\[multilib\]' /etc/pacman.conf 2>/dev/null; then
    warn "Steam needs the multilib repository. Uncomment the [multilib] section in /etc/pacman.conf and run again."
    return 1
  fi
  install_pacman steam
}
