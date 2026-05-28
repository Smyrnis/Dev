#!/usr/bin/env bash
# =============================================================================
# path_finder.sh — Verify critical tool paths; exit non-zero if anything
#                  is missing. Used as a post-install sanity check.
# Author: Giannis Smyrnis
# =============================================================================

set -euo pipefail

REQUIRED_TOOLS=(
  git
  curl
  wget
  zsh
  tmux
  docker
  kubectl
  helm
  lazygit
  zed
  ghostty
  fzf
  rg          # ripgrep
  jq
)

OPTIONAL_TOOLS=(
  k9s
  sourcegit
  dbeaver
  localsend
  yay          # Arch only
)

log_ok()   { echo "  [✓] $1"; }
log_miss() { echo "  [✗] $1  ← NOT FOUND"; }
log_opt()  { echo "  [~] $1  (optional, not found)"; }

failures=0

echo ""
echo "=== Required tools ==="
for tool in "${REQUIRED_TOOLS[@]}"; do
  if command -v "$tool" &>/dev/null; then
    log_ok "$tool  →  $(command -v "$tool")"
  else
    log_miss "$tool"
    ((failures++))
  fi
done

echo ""
echo "=== Optional tools ==="
for tool in "${OPTIONAL_TOOLS[@]}"; do
  if command -v "$tool" &>/dev/null; then
    log_ok "$tool  →  $(command -v "$tool")"
  else
    log_opt "$tool"
  fi
done

echo ""
echo "=== Config symlinks ==="
declare -A EXPECTED_CONFIGS=(
  ["$HOME/.config/ghostty/config"]="ghostty"
  ["$HOME/.config/zed/settings.json"]="zed"
  ["$HOME/.tmux.conf"]="tmux"
)

for path in "${!EXPECTED_CONFIGS[@]}"; do
  label="${EXPECTED_CONFIGS[$path]}"
  if [ -e "$path" ]; then
    log_ok "$label  →  $path"
  else
    log_miss "$label config missing at $path"
    ((failures++))
  fi
done

echo ""
if [ "$failures" -eq 0 ]; then
  echo "All checks passed."
  exit 0
else
  echo "$failures check(s) failed. Re-run the installer or check manually."
  exit 1
fi