#!/usr/bin/env bash

describe_fn smyrnis_theme "build the Smyrnis theme, link it into ~/.themes and ~/.config/gtk-4.0, enable User Themes, switch the GTK and shell theme to Smyrnis (log out afterwards)"

SMYRNIS_THEME_NAME="Smyrnis"
USER_THEME_UUID="user-theme@gnome-shell-extensions.gcampax.github.com"

smyrnis_theme() {
  local theme_dir="$SMYRNIS_ROOT/gnome-themes"
  [[ -d "$theme_dir" ]] || { warn "Missing $theme_dir"; return 1; }

  log "Building the theme"
  run "$theme_dir/build.sh"

  link_config "$theme_dir" "$HOME/.themes/$SMYRNIS_THEME_NAME"
  link_config "$theme_dir/gtk-4.0/gtk.css" "$HOME/.config/gtk-4.0/gtk.css"
  link_config "$theme_dir/gtk-4.0/gtk-dark.css" "$HOME/.config/gtk-4.0/gtk-dark.css"
  link_config "$theme_dir/assets" "$HOME/.config/assets"

  enable_user_theme_extension
  set_gsetting org.gnome.shell.extensions.user-theme name "$SMYRNIS_THEME_NAME"
  set_gsetting org.gnome.desktop.interface gtk-theme "$SMYRNIS_THEME_NAME"

  warn "Log out and back in to finish: GNOME loads the User Themes extension and the shell theme at login."
}

enable_user_theme_extension() {
  local current new
  current="$(gsettings get org.gnome.shell enabled-extensions)"
  if [[ "$current" == *"'$USER_THEME_UUID'"* ]]; then
    log "User Themes extension already enabled"
    return 0
  fi
  if [[ "$current" == "@as []" || "$current" == "[]" ]]; then
    new="['$USER_THEME_UUID']"
  else
    new="${current%]}, '$USER_THEME_UUID']"
  fi
  log "Enabling the User Themes extension"
  run gsettings set org.gnome.shell enabled-extensions "$new"
}

set_gsetting() {
  local schema="$1" key="$2" value="$3"
  if [[ "$DRY_RUN" != 1 ]] && ! gsettings list-keys "$schema" &>/dev/null; then
    warn "Settings schema $schema is missing; is gnome-shell-extensions installed?"
    return 1
  fi
  if [[ "$(gsettings get "$schema" "$key" 2>/dev/null)" == "'$value'" ]]; then
    log "$schema $key is already $value"
    return 0
  fi
  log "Setting $schema $key to $value"
  run gsettings set "$schema" "$key" "$value"
}
