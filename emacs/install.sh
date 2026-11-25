#!/usr/bin/env bash
# Installs this Emacs config: links it into ~/.emacs.d and installs its packages.
# Usage: ./install.sh [-n]    (-n = dry run, change nothing)
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.emacs.d"
DRY=0
[[ "${1:-}" == -n ]] && DRY=1

run() {
  if ((DRY)); then echo "would run: $*"; else "$@"; fi
}

command -v emacs >/dev/null || { echo "emacs is not installed (need 29+, e.g. sudo apt install emacs)" >&2; exit 1; }
emacs --batch --eval '(kill-emacs (if (>= emacs-major-version 29) 0 1))' ||
  { echo "Emacs 29 or newer is required" >&2; exit 1; }

# vterm (modules/terminal.el) compiles a native module and needs these.
if command -v apt-get >/dev/null; then
  missing=()
  for pkg in cmake libvterm-dev build-essential; do
    dpkg -s "$pkg" &>/dev/null || missing+=("$pkg")
  done
  ((${#missing[@]} == 0)) || run sudo apt-get install -y "${missing[@]}"
elif command -v pacman >/dev/null; then
  run sudo pacman -S --needed --noconfirm cmake libvterm base-devel
else
  echo "WARNING: install cmake and libvterm (dev files) yourself, vterm needs them" >&2
fi

run mkdir -p "$DEST"
# Only the config is linked; elpa/, backups/ and custom.el stay real files in ~/.emacs.d.
for name in early-init.el init.el README.md core modules; do
  src="$HERE/$name" dst="$DEST/$name"
  if [[ -L "$dst" && "$(readlink -f "$dst")" == "$(readlink -f "$src")" ]]; then
    echo "$dst already linked"
    continue
  fi
  if [[ -e "$dst" || -L "$dst" ]]; then
    backup="$dst.bak.$(date +%Y%m%d%H%M%S)"
    echo "Backing up $dst to $backup"
    run mv "$dst" "$backup"
  fi
  echo "Linking $dst -> $src"
  run ln -sfn "$src" "$dst"
done

# A ~/.emacs file makes Emacs ignore ~/.emacs.d/init.el.
[[ -e "$HOME/.emacs" ]] && echo "WARNING: ~/.emacs exists and shadows ~/.emacs.d/init.el; move it away" >&2

# Needs network. Skipped in dry run because init.el is not linked yet.
run emacs --batch --eval "(package-activate-all)" -l "$DEST/init.el" -f rc/install-packages
