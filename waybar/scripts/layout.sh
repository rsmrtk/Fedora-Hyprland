#!/usr/bin/env bash
set -euo pipefail

have_jq() { command -v jq >/dev/null 2>&1; }

get_hypr_layout() {
  command -v hyprctl >/dev/null 2>&1 || return 1
  have_jq || return 1
  pgrep -x Hyprland >/dev/null 2>&1 || return 1
  hyprctl -j devices | jq -r '.keyboards[] | select(.main == true) | .active_keymap' | awk 'NR==1 {print; exit}'
}

get_sway_layout() {
  command -v swaymsg >/dev/null 2>&1 || return 1
  have_jq || return 1
  pgrep -x sway >/dev/null 2>&1 || return 1
  swaymsg -r -t get_inputs | jq -r '.[] | select(.type=="keyboard" and .xkb_active_layout_name != null) | .xkb_active_layout_name' | awk 'NR==1 {print; exit}'
}

build_payload() {
  local layout=""
  layout=$(get_hypr_layout || true)
  if [ -z "$layout" ]; then
    layout=$(get_sway_layout || true)
  fi
  if [ -z "$layout" ] && command -v localectl >/dev/null 2>&1; then
    layout=$(localectl status 2>/dev/null | awk -F: '/X11 Layout/{gsub(/^[ \t]+/,"",$2); print toupper($2); exit}')
  fi
  if [ -z "$layout" ]; then
    layout="??"
  fi

  local short
  short=$(printf '%s' "$layout" | sed 's/[^[:alpha:]]//g' | head -c2 | tr '[:lower:]' '[:upper:]')
  if [ -z "$short" ]; then
    short=$(printf '%s' "$layout" | cut -c1-2 | tr '[:lower:]' '[:upper:]')
  fi
  local text
  text=$(printf '󰌌 %s' "$short")
  printf '{"text":"%s","alt":"%s","tooltip":"%s","class":["layout-indicator"]}' "$text" "$layout" "$layout"
}

emit_once() {
  build_payload
  printf '\n'
}

watch_loop() {
  local last=""
  while true; do
    local current
    current=$(build_payload)
    if [ -n "$current" ] && [ "$current" != "$last" ]; then
      printf '%s\n' "$current"
      last="$current"
    fi
    sleep 0.3
  done
}

if [ "${1:-}" = "--watch" ]; then
  watch_loop
else
  emit_once
fi
