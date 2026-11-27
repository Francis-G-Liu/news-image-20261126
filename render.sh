#!/bin/sh
# Renders poster.html to entry.png at exactly 1024x1024 with headless Chromium.
# Run from this directory after editing poster.html.
set -e
CHROME="$HOME/.cache/ms-playwright/chromium-1255/chrome-linux64/chrome"
"$CHROME" --headless=new --disable-gpu --no-sandbox --hide-scrollbars \
  --force-device-scale-factor=1 --window-size=1024,1024 \
  --screenshot=entry.png "file://$PWD/poster.html"
