#!/usr/bin/env bash

describe_fn rust_ubuntu "install Rust with the official rustup script into ~/.cargo"
describe_fn rust_arch "install rustup and set the stable toolchain as default"

rust_ubuntu() {
  if command -v rustc &>/dev/null; then
    log "rust already installed"
    return 0
  fi
  run_sh "curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y"
}

rust_arch() {
  install_pacman rustup
  if rustup default &>/dev/null; then
    log "rust toolchain already set up"
    return 0
  fi
  run rustup default stable
}
