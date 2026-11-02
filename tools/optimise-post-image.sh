#!/usr/bin/env bash
#
# Resize and re-compress a blog post image for petesmithdesign.com.
#
# POSTING.md puts the sensible upper bound for a cover image at ~700KB. This machine
# has no ImageMagick and no cwebp, so this wraps `sips`, which ships with macOS.
#
# Usage:
#   tools/optimise-post-image.sh [-n] [-j] [-w WIDTH] [-q QUALITY] FILE...
#
#   -n          dry run: report sizes and dimensions, change nothing
#   -j          convert to JPEG (default keeps the file's existing format)
#   -w WIDTH    max dimension in pixels (default 1600); images already smaller than
#               this are never upscaled
#   -q QUALITY  JPEG quality 1-100 (default 70); ignored for PNG output
#
# PNGs are resized but left as PNGs, since `sips` can't quantise a palette and JPEG
# artefacts show badly on screenshots and flat vector art. If a resized PNG is still
# over budget, re-run it with -j.
#
# NOTE: files are rewritten IN PLACE (and -j replaces a .png with a .jpg). Keep your
# original somewhere else, or commit first. Use -n to see what would happen.

set -euo pipefail

MAX_DIM=1600
QUALITY=70
DRY_RUN=0
FORCE_JPEG=0
TARGET_BYTES=716800 # ~700KB

usage() { echo "usage: $0 [-n] [-j] [-w WIDTH] [-q QUALITY] FILE..." >&2; exit 2; }

while getopts ":njw:q:" opt; do
  case "$opt" in
    n) DRY_RUN=1 ;;
    j) FORCE_JPEG=1 ;;
    w) MAX_DIM="$OPTARG" ;;
    q) QUALITY="$OPTARG" ;;
    *) usage ;;
  esac
done
shift $((OPTIND - 1))

[ "$#" -eq 0 ] && usage

human() { awk -v b="$1" 'BEGIN { printf (b > 1048576) ? "%.1fMB\n" : "%.0fKB\n", (b > 1048576) ? b/1048576 : b/1024 }'; }
dims()  { sips -g pixelWidth -g pixelHeight "$1" | awk '/pixelWidth/ { w=$2 } /pixelHeight/ { h=$2 } END { print w "x" h }'; }
longest() { sips -g pixelWidth -g pixelHeight "$1" | awk '/pixel(Width|Height)/ { if ($2 > m) m = $2 } END { print m }'; }

for src in "$@"; do
  if [ ! -f "$src" ]; then
    echo "skip   $src — not a file" >&2
    continue
  fi

  before=$(stat -f%z "$src")
  src_dims=$(dims "$src")
  src_format=$(sips -g format "$src" | awk '/format:/ { print $2 }')

  if [ "$DRY_RUN" -eq 1 ]; then
    printf '%-56s %8s  %-11s %s\n' "$src" "$(human "$before")" "$src_dims" "$src_format"
    continue
  fi

  # Only resize when the image is actually bigger than the target — sips -Z will
  # happily upscale, which makes the file larger and the picture worse.
  resize=()
  [ "$(longest "$src")" -gt "$MAX_DIM" ] && resize=(-Z "$MAX_DIM")

  if [ "$FORCE_JPEG" -eq 1 ] || [ "$src_format" = "jpeg" ]; then
    out_format=jpeg
    out_ext=jpg
    encode=(-s format jpeg -s formatOptions "$QUALITY")
  else
    out_format="$src_format"
    out_ext="${src##*.}"
    encode=(-s format "$src_format")
  fi

  if [ "${#resize[@]}" -eq 0 ] && [ "$out_format" = "$src_format" ] && [ "$out_format" != "jpeg" ]; then
    printf '%-56s %8s  %-11s already within %spx, left alone\n' \
      "$src" "$(human "$before")" "$src_dims" "$MAX_DIM"
    continue
  fi

  tmp="$(mktemp "${TMPDIR:-/tmp}/optimise-post-image.XXXXXX").$out_ext"
  trap 'rm -f "$tmp"' EXIT

  sips "${encode[@]}" "${resize[@]+"${resize[@]}"}" "$src" --out "$tmp" >/dev/null

  case "$src" in
    *."$out_ext") out="$src" ;;
    *) out="${src%.*}.$out_ext" ;;
  esac

  mv "$tmp" "$out"
  trap - EXIT
  [ "$out" != "$src" ] && rm -f "$src"

  after=$(stat -f%z "$out")
  printf '%-56s %8s -> %8s  %s\n' "$out" "$(human "$before")" "$(human "$after")" "$(dims "$out")"

  if [ "$after" -gt "$TARGET_BYTES" ]; then
    if [ "$out_format" = "jpeg" ]; then
      echo "       still over ~700KB — try a lower -q or a smaller -w" >&2
    else
      echo "       still over ~700KB — try -j to convert it to JPEG" >&2
    fi
  fi
done
