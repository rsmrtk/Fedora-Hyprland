#!/usr/bin/env bash
set -euo pipefail

WALLPAPER_DIR="${WALLPAPER_DIR:-$HOME/hyprland_wallpapers}"
INDEX_FILE="$HOME/.cache/hypr-wallpaper-index"
LIST_FILE="$HOME/.cache/hypr-wallpaper-list"

direction="${1:-next}"

mkdir -p "$(dirname "$INDEX_FILE")"

if ! pgrep -x swww-daemon >/dev/null; then
    swww-daemon &
    sleep 0.3
fi

if [[ ! -s "$LIST_FILE" ]]; then
    find "$WALLPAPER_DIR" -maxdepth 1 -type f \
        \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) \
        | sort >"$LIST_FILE"
fi

total="$(wc -l <"$LIST_FILE")"
if [[ "$total" -eq 0 ]]; then
    notify-send "Wallpaper" "No images found in $WALLPAPER_DIR"
    exit 1
fi

idx=0
[[ -f "$INDEX_FILE" ]] && idx="$(<"$INDEX_FILE")"

case "$direction" in
    next) idx=$(( (idx + 1) % total )) ;;
    prev) idx=$(( (idx - 1 + total) % total )) ;;
    *)    idx=$(( (idx + 1) % total )) ;;
esac

pick="$(sed -n "$((idx + 1))p" "$LIST_FILE")"

swww img "$pick" \
    --transition-type grow \
    --transition-duration 1 \
    --transition-fps 60

echo "$idx" >"$INDEX_FILE"
notify-send -t 2000 "Wallpaper $((idx + 1))/$total" "$(basename "$pick")"
