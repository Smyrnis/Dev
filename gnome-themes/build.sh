#!/usr/bin/env bash
# Compile the theme SCSS with sassc (libsass, the compiler Yaru/Adwaita use).
# Usage: ./build.sh [gtk3|gtk4|shell|all]   (default: all)
set -euo pipefail
cd "$(dirname "$0")"

command -v sassc >/dev/null || { echo "sassc not found: sudo apt install sassc" >&2; exit 1; }

build_gtk() {
    sassc -M -t expanded "$1/gtk.scss" "$1/gtk.css"
    sassc -M -t expanded "$1/gtk-dark.scss" "$1/gtk-dark.css"
}

# Switch the GTK theme away and back so running GTK3 apps reload the new CSS.
# Restores whatever theme is currently set, so it never changes your theme.
reload_gtk3() {
    command -v gsettings >/dev/null || return 0
    local key=org.gnome.desktop.interface current
    current=$(gsettings get $key gtk-theme) || return 0
    gsettings set $key gtk-theme Adwaita
    sleep 0.3
    gsettings set $key gtk-theme "${current//\'/}"
}

case "${1:-all}" in
    gtk3)  build_gtk gtk-3.0; reload_gtk3 ;;
    gtk4)  build_gtk gtk-4.0 ;;
    shell) sassc -M -t expanded gnome-shell/gnome-shell.scss gnome-shell/gnome-shell.css ;;
    all)   build_gtk gtk-3.0; build_gtk gtk-4.0
           sassc -M -t expanded gnome-shell/gnome-shell.scss gnome-shell/gnome-shell.css
           reload_gtk3 ;;
    *)     echo "usage: $0 [gtk3|gtk4|shell|all]" >&2; exit 1 ;;
esac
