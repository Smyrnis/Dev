#!/usr/bin/env bash

describe_fn node_ubuntu "apt install nodejs npm (skipped if node is already installed)"

node_ubuntu() {
  if command -v node &>/dev/null; then
    log "node.js already installed"
    return 0
  fi
  install_apt nodejs npm
}
