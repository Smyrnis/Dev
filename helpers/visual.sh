#!/usr/bin/env bash
# ==============================================================================
# visual.sh - The graphical, choosing part of the install. Shows a whiptail
#             checklist of every category and prints the tags the user picked
#             to stdout, for main.sh to dispatch.
# Author: Giannis Smyrnis
# ==============================================================================
set -euo pipefail

if ! command -v whiptail &>/dev/null; then
  echo "[visual] whiptail not found, install whiptail to use the graphical chooser." >&2
  exit 1
fi

whiptail --title "Smyrnis Dev Env Installer" --checklist \
  "Space to toggle, Enter to confirm" 24 78 15 \
  basic       "Basic tools (git, curl, wget, gh, build-essential...)"  ON \
  video       "Video tool (vlc)"                                      ON \
  application "Applications (vscode, sourcegit, dbeaver, kitty...)"   ON \
  language    "Languages (rust, go, python3, node.js)"                ON \
  database    "Databases (mariadb, postgres, sqlite3, redis)"         ON \
  llm         "LLM provider (claude cli)"                             ON \
  container   "Containers (docker)"                                   ON \
  browser     "Browser (google-chrome)"                               ON \
  ubuntu      "Ubuntu packages (gnome-tweaks)"                        ON \
  custome     "Custome configs (kitty theme + default terminal)"      ON \
  image       "Image manipulator (GIMP, snap)"                        OFF \
  games       "Games (Steam, snap)"                                   OFF \
  server      "Web server (apache2)"                                  OFF \
  3>&1 1>&2 2>&3
