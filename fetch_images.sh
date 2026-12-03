#!/usr/bin/env bash
# One-off: downloads the three photos from the current GoDaddy site into assets/images/.
# Run from the repository root before your first push (and before the old site goes offline).
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p assets/images
base="https://img1.wsimg.com/isteam/ip/73733d8e-1f4e-405a-a5d8-2cfd09fc47bb"

curl -fL "$base/DSC_2107.jpeg/:/rs=w:1600,m"        -o assets/images/julia-coursey.jpeg
curl -fL "$base/IMG_6554.jpeg/:/rs=w:1600,m"        -o assets/images/whale.jpeg
curl -fL "$base/julia%20w%20booth.jpg/:/rs=w:900,m" -o assets/images/julia-booth.jpg

echo "Done:"; ls -lh assets/images
