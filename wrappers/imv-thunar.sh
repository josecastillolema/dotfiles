#!/bin/bash

imv_sized() {
    local file="$1"
    shift
    local dims w h max_w max_h scale_w scale_h scale
    dims=$(identify -format '%w %h' "$file[0]" 2>/dev/null) || { exec imv "$@"; }
    w=${dims% *}
    h=${dims#* }
    read -r max_w max_h < <(swaymsg -t get_outputs -r 2>/dev/null \
        | jq -r '[.[] | select(.focused)] | if length > 0 then .[0] else .[-1] end | "\(.rect.width) \(.rect.height)"')
    max_w=${max_w:-1920}
    max_h=${max_h:-1080}
    max_w=$((max_w * 90 / 100))
    max_h=$((max_h * 90 / 100))
    if [ "$w" -gt "$max_w" ] || [ "$h" -gt "$max_h" ]; then
        scale_w=$((max_w * 1000 / w))
        scale_h=$((max_h * 1000 / h))
        if [ "$scale_w" -lt "$scale_h" ]; then
            scale=$scale_w
        else
            scale=$scale_h
        fi
        w=$((w * scale / 1000))
        h=$((h * scale / 1000))
    fi
    exec imv -W "$w" -H "$h" "$@"
}

if [ $# -eq 0 ]; then
    exec imv
fi

if [ $# -ge 2 ]; then
    imv_sized "$1" "$@"
fi

target="$(realpath "$1")"
dir="$(dirname "$target")"

sort_column=$(gio info -a "metadata::thunar-sort-column" "$dir" 2>/dev/null \
    | grep "thunar-sort-column" | sed 's/.*: //')
if [ -z "$sort_column" ]; then
    sort_column=$(xfconf-query -c thunar -p /last-sort-column 2>/dev/null)
fi
sort_column="${sort_column:-THUNAR_COLUMN_NAME}"

sort_order=$(gio info -a "metadata::thunar-sort-order" "$dir" 2>/dev/null \
    | grep "thunar-sort-order" | sed 's/.*: //')
if [ -z "$sort_order" ]; then
    sort_order=$(xfconf-query -c thunar -p /last-sort-order 2>/dev/null)
fi
sort_order="${sort_order:-GTK_SORT_ASCENDING}"

rev=""
sort_flags="n"
if [ "$sort_order" = "GTK_SORT_DESCENDING" ]; then
    rev="-r"
    sort_flags="nr"
fi

find_images() {
    find "$dir" -maxdepth 1 -not -name '.*' \( \
        -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' \
        -o -iname '*.gif' -o -iname '*.bmp' -o -iname '*.tiff' \
        -o -iname '*.tif' -o -iname '*.svg' -o -iname '*.webp' \
        -o -iname '*.avif' -o -iname '*.heif' -o -iname '*.heic' \
        -o -iname '*.jxl' -o -iname '*.qoi' -o -iname '*.ff' \
    \) -print0
}

files=()

case "$sort_column" in
    THUNAR_COLUMN_NAME)
        while IFS= read -r -d '' f; do
            files+=("$f")
        done < <(find_images | sort -z -fV $rev)
        ;;
    THUNAR_COLUMN_DATE_MODIFIED)
        while IFS=$'\t' read -r _ f; do
            files+=("$f")
        done < <(find_images | xargs -0 stat --format=$'%Y\t%n' | sort -t$'\t' -k1,1${sort_flags})
        ;;
    THUNAR_COLUMN_DATE_CREATED)
        while IFS=$'\t' read -r _ f; do
            files+=("$f")
        done < <(find_images | xargs -0 stat --format=$'%W\t%n' | sort -t$'\t' -k1,1${sort_flags})
        ;;
    THUNAR_COLUMN_SIZE)
        while IFS=$'\t' read -r _ f; do
            files+=("$f")
        done < <(find_images | xargs -0 stat --format=$'%s\t%n' | sort -t$'\t' -k1,1${sort_flags})
        ;;
    *)
        while IFS= read -r -d '' f; do
            files+=("$f")
        done < <(find_images | sort -z -fV $rev)
        ;;
esac

imv_sized "$target" -n "$target" "${files[@]}"
