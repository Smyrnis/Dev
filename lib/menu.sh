#!/usr/bin/env bash

choose_categories() {
  local -a ids=("${CATEGORY_IDS[@]}")
  local -A on=()
  local id i mark reply tok
  for id in "${ids[@]}"; do
    [[ "${CATEGORY_DEFAULT[$id]}" == on ]] && on[$id]=1
  done
  while true; do
    printf '\n  Smyrnis dev-env installer (%s)\n\n' "$DISTRO"
    for i in "${!ids[@]}"; do
      id="${ids[$i]}"
      mark=' '
      [[ -n "${on[$id]:-}" ]] && mark='x'
      printf '  %2d) [%s] %-12s %s\n' "$((i + 1))" "$mark" "$id" "${CATEGORY_DESC[$id]}"
    done
    printf '\n  Type numbers to toggle (e.g. "1 4 7"), a = all, n = none, Enter = start, q = quit\n'
    read -rp '  > ' reply </dev/tty
    case "$reply" in
      "") break ;;
      q | Q) return 1 ;;
      a | A) for id in "${ids[@]}"; do on[$id]=1; done ;;
      n | N) on=() ;;
      *)
        for tok in ${reply//,/ }; do
          if [[ "$tok" =~ ^[0-9]+$ ]] && (( tok >= 1 && tok <= ${#ids[@]} )); then
            id="${ids[$((tok - 1))]}"
            if [[ -n "${on[$id]:-}" ]]; then unset "on[$id]"; else on[$id]=1; fi
          else
            warn "Ignoring '$tok'"
          fi
        done
        ;;
    esac
  done
  SELECTED=()
  for id in "${ids[@]}"; do
    [[ -n "${on[$id]:-}" ]] && SELECTED+=("$id")
  done
  return 0
}
