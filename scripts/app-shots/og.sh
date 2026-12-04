#!/bin/zsh
# Renders og.html into public/og-mediator.png with headless Brave.
set -e
cd "${0:A:h}"
"/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" --headless=new --disable-gpu --hide-scrollbars \
  --force-device-scale-factor=1 --window-size=2400,1260 --virtual-time-budget=4000 \
  --screenshot="$PWD/../../public/og-mediator.png" "file://$PWD/og.html" 2>/dev/null
magick ../../public/og-mediator.png -alpha off -strip ../../public/og-mediator.png
echo public/og-mediator.png
