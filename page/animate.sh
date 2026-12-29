#!/usr/bin/env bash
# Makes an animated icon out of pictures: animate.sh icon.gif 001.png 002.png ...
# 20 pictures per second. Needs ImageMagick.
set -euo pipefail
out=$1; shift
# All pictures share one palette with their exact colors. Dithering would sprinkle dots over the plain areas.
[ "$(magick "$@" -append -format %k info:)" -le 255 ] || { echo "More than 255 colors, a GIF cannot have them" >&2; exit 1; }
magick -delay 5 -loop 0 "$@" +dither +remap -layers OptimizeFrame "$out"
# Compare every picture, because nobody notices a wrong color in a hurry.
check=$(mktemp -d); trap 'rm -rf "${check:?}"' EXIT
magick "$out" -coalesce "$check/%04d.png"
i=0
for picture in "$@"; do
  magick compare -metric AE "$picture" "$check/$(printf %04d $i).png" null: 2> /dev/null || { echo "$picture has other colors in the GIF" >&2; exit 1; }
  i=$((i + 1))
done
