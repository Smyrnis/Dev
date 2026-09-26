#!/usr/bin/env bash

describe_fn claude_cli "install the Claude Code CLI with its official script"

claude_cli() {
  if command -v claude &>/dev/null; then
    log "claude cli already installed"
    return 0
  fi
  run_sh "curl -fsSL https://claude.ai/install.sh | bash"
}
