#!/usr/bin/env bash
set -euo pipefail
project_dir=$(cd -- "$(dirname -- "$0")/.." && pwd)
# Unity builds use the exported assets. Keep source Blender files and
# verification captures available when running this script directly.
options=(-az --exclude Library --exclude Temp --exclude Logs --exclude Builds
         --exclude obj --exclude bin --exclude .git --exclude __pycache__ --exclude '*.blend1')
if [[ "${1:-}" == --build-only ]]; then
  options+=(--exclude='/Docs/' --exclude='/art-source/')
fi
ssh -o BatchMode=yes -o StrictHostKeyChecking=yes kiki-unity 'mkdir -p /home/jim/Projects/kikis-delivery-desktop'
rsync "${options[@]}" "$project_dir/" kiki-unity:/home/jim/Projects/kikis-delivery-desktop/
