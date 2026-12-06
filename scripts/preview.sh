#!/usr/bin/env bash
set -euo pipefail

# Screenshot an HTML preview with Chrome headless.
# Usage: ./scripts/preview.sh <input.html> <output.png> [height]
html="${1:?usage: preview.sh <input.html> <output.png> [height]}"
out="${2:?usage: preview.sh <input.html> <output.png> [height]}"
height="${3:-1200}"
chrome="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
if [[ ! -x "$chrome" ]]; then
  echo "Google Chrome not found" >&2
  exit 127
fi
"$chrome" --headless=new --disable-gpu --hide-scrollbars \
  --window-size=1100,"$height" --screenshot="$out" "file://$(cd "$(dirname "$html")" && pwd)/$(basename "$html")" \
  >/dev/null 2>&1
echo "SHOT: $out"
