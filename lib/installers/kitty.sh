#!/usr/bin/env bash

describe_fn kitty_config "link ~/.config/kitty to this repo's kitty config, make kitty the default terminal"

kitty_config() {
  link_config "$SMYRNIS_ROOT/configs/kitty" "$HOME/.config/kitty"
  local kitty list="$HOME/.config/xdg-terminals.list"
  kitty="$(command -v kitty || true)"
  if [[ -z "$kitty" ]]; then
    warn "kitty is not installed yet; install the application category first to make it the default terminal"
    return 0
  fi
  if [[ "$(head -n1 "$list" 2>/dev/null)" == kitty.desktop ]]; then
    log "kitty is already the preferred terminal"
  else
    log "Making kitty the preferred terminal ($list)"
    run_sh "{ echo kitty.desktop; grep -vx kitty.desktop '$list' 2>/dev/null || true; } > '$list.new' && mv '$list.new' '$list'"
  fi
  [[ "$DISTRO" == ubuntu ]] || return 0
  if update-alternatives --query x-terminal-emulator 2>/dev/null | grep -qx "Value: $kitty"; then
    log "kitty is already the system terminal (x-terminal-emulator)"
    return 0
  fi
  run sudo update-alternatives --install /usr/bin/x-terminal-emulator x-terminal-emulator "$kitty" 50
  run sudo update-alternatives --set x-terminal-emulator "$kitty"
}
