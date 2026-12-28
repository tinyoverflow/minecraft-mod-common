#!/usr/bin/env bash
# Draws a play button on the thumbnail of a video, for the README. Needs ImageMagick.
# ./play-button.sh <thumbnail> <gallery/video.jpg> [pixels further down, if the middle shows something important]
set -euo pipefail
y=$((2 * ${3:-0}))
magick "$1" -resize 1920x1080 \
    \( -size 3840x2160 xc:none -fill '#000000a0' -draw "roundrectangle 1624,$((784 + y)) 2216,$((1204 + y)) 96,96" -blur 0x24 -resize 1920x1080 \) -composite \
    \( -size 3840x2160 xc:none -fill '#d23c2e' -draw "roundrectangle 1640,$((780 + y)) 2200,$((1180 + y)) 90,90" \
        -fill white -draw "polygon 1840,$((870 + y)) 1840,$((1090 + y)) 2030,$((980 + y))" -resize 1920x1080 \) -composite \
    -quality 90 "$2"
