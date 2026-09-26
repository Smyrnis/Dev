#!/usr/bin/env bash

describe_fn hyprland_configs "link ~/.config/hypr, ~/.config/waybar and ~/.config/tofi to this repo's Hyprland configs"

hyprland_configs() {
  local name
  for name in hypr waybar tofi; do
    link_config "$SMYRNIS_ROOT/hyprland/configs/$name" "$HOME/.config/$name"
  done
}
