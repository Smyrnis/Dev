#!/usr/bin/env bash

declare -a CATEGORY_IDS=()
declare -A CATEGORY_DESC=()
declare -A CATEGORY_DEFAULT=()
declare -a ITEM_CATEGORY=()
declare -a ITEM_NAME=()
declare -a ITEM_UBUNTU=()
declare -a ITEM_ARCH=()
declare -a SELECTED=()
declare -A FN_INFO=()

load_list() {
  local file="$1" line cat def desc name ubuntu arch
  [[ -r "$file" ]] || die "Cannot read $file"
  while IFS= read -r line || [[ -n "$line" ]]; do
    [[ -z "${line//[[:space:]]/}" ]] && continue
    if [[ "$line" == @* ]]; then
      read -r cat def desc <<<"${line#@}"
      CATEGORY_IDS+=("$cat")
      CATEGORY_DEFAULT[$cat]="$def"
      CATEGORY_DESC[$cat]="$desc"
      continue
    fi
    read -r cat name ubuntu arch <<<"$line"
    [[ -n "${arch:-}" ]] || die "Malformed line in $file: $line"
    [[ -n "${CATEGORY_DESC[$cat]+x}" ]] || die "Unknown category '$cat' in $file: $line"
    ITEM_CATEGORY+=("$cat")
    ITEM_NAME+=("$name")
    ITEM_UBUNTU+=("$ubuntu")
    ITEM_ARCH+=("$arch")
  done <"$file"
}

item_spec() {
  if [[ "$DISTRO" == ubuntu ]]; then
    echo "${ITEM_UBUNTU[$1]}"
  else
    echo "${ITEM_ARCH[$1]}"
  fi
}

print_list() {
  local cat i
  for cat in "${CATEGORY_IDS[@]}"; do
    printf '\n%s (%s) - %s\n' "$cat" "${CATEGORY_DEFAULT[$cat]}" "${CATEGORY_DESC[$cat]}"
    for i in "${!ITEM_NAME[@]}"; do
      [[ "${ITEM_CATEGORY[$i]}" == "$cat" ]] || continue
      printf '    %-18s %s\n' "${ITEM_NAME[$i]}" "$(item_spec "$i")"
    done
  done
  echo
}

select_by_ids() {
  local id
  SELECTED=()
  for id in "$@"; do
    [[ -n "${CATEGORY_DESC[$id]+x}" ]] || die "Unknown category: $id (see --list)"
    SELECTED+=("$id")
  done
}

describe_fn() {
  FN_INFO[$1]="$2"
}

describe_spec() {
  local spec="$1" body
  body="${spec#*:}"
  case "$spec" in
    -) echo "nothing on $DISTRO" ;;
    apt:*) echo "apt install ${body//,/ }" ;;
    pacman:*) echo "pacman install ${body//,/ }" ;;
    aur:*) echo "AUR install (yay) ${body//,/ }" ;;
    snap:*+classic) echo "snap install ${body%+classic} (classic)" ;;
    snap:*) echo "snap install $body" ;;
    fn:*) echo "${FN_INFO[$body]:-custom step $body}" ;;
    *) echo "$spec" ;;
  esac
}

confirm_plan() {
  local assume_yes="${1:-0}" cat i spec uses_pacman=0 uses_aur=0 reply
  printf '\n  This will do the following on %s:\n' "$DISTRO"
  for cat in "${SELECTED[@]}"; do
    printf '\n  %s - %s\n' "$cat" "${CATEGORY_DESC[$cat]}"
    for i in "${!ITEM_NAME[@]}"; do
      [[ "${ITEM_CATEGORY[$i]}" == "$cat" ]] || continue
      spec="$(item_spec "$i")"
      [[ "$spec" == pacman:* || "$spec" == fn:*_arch ]] && uses_pacman=1
      [[ "$spec" == aur:* ]] && uses_aur=1
      printf '    - %-16s %s\n' "${ITEM_NAME[$i]}" "$(describe_spec "$spec")"
    done
  done
  printf '\n  Also:\n'
  printf '    - asks for your sudo password once; installs run as root\n'
  (( uses_pacman || uses_aur )) && printf '    - first syncs and upgrades the whole system (pacman -Syu)\n'
  (( uses_aur )) && printf '    - installs the yay AUR helper if it is missing\n'
  printf '    - skips anything already installed\n'
  printf '    - moves any config it replaces to a .bak.<date> backup instead of deleting it\n\n'
  if [[ "$assume_yes" == 1 ]]; then
    log "--yes given, continuing"
    return 0
  fi
  if ! { : </dev/tty; } 2>/dev/null; then
    die "Cannot ask for confirmation without a terminal; re-run with --yes to accept"
  fi
  reply=""
  read -rp '  Type yes to continue, anything else to cancel: ' reply </dev/tty || true
  [[ "$reply" == yes || "$reply" == y ]]
}

run_selected() {
  local -a failed=()
  local cat i spec rc
  for cat in "${SELECTED[@]}"; do
    log "=== $cat: ${CATEGORY_DESC[$cat]} ==="
    for i in "${!ITEM_NAME[@]}"; do
      [[ "${ITEM_CATEGORY[$i]}" == "$cat" ]] || continue
      spec="$(item_spec "$i")"
      log "-> ${ITEM_NAME[$i]} ($spec)"
      set +e
      (
        set -e
        export LOG_TAG="${ITEM_NAME[$i]}"
        install_spec "$spec"
      )
      rc=$?
      set -e
      (( rc == 0 )) || failed+=("$cat/${ITEM_NAME[$i]}")
    done
  done
  echo
  if (( ${#failed[@]} )); then
    warn "Finished with ${#failed[@]} failure(s): ${failed[*]}"
    warn "Scroll up for the errors, fix them, and run again; finished items are skipped."
    return 1
  fi
  log "All done."
}
