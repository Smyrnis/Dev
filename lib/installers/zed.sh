#!/usr/bin/env bash

describe_fn zed_ubuntu "install Zed with its official script into ~/.local"

zed_ubuntu() {
  if command -v zed &>/dev/null || [[ -x "$HOME/.local/bin/zed" ]]; then
    log "zed already installed"
    return 0
  fi
  run_sh "curl -fsSL https://zed.dev/install.sh | sh"
}
