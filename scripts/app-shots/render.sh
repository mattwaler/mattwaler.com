#!/bin/zsh
# Renders compose.html into the 700 × 900 app images on cdn.mattwaler.com, with headless Brave.
# Captures come from each app's repo next to this one in ~/Code: the App Store captures in
# AppStore/Screenshots/captures, plus a few extra screens in AppStore/Website/captures.
# Usage: ./render.sh   → out/<cdn path>.webp, ready to upload to the R2 bucket as-is
set -e
cd "${0:A:h}"
BROWSER="/Applications/Brave Browser.app/Contents/MacOS/Brave Browser"
rm -rf out
mkdir -p out/repeaters out/mediator

render() { # render <cdn path> <query>
  "$BROWSER" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
    --window-size=700,900 --virtual-time-budget=4000 --default-background-color=00000000 \
    --allow-file-access-from-files \
    --screenshot="$PWD/out/$1.png" "file://$PWD/compose.html?$2" 2>/dev/null
  magick "out/$1.png" -quality 88 -define webp:alpha-quality=100 "out/$1.webp"
  rm "out/$1.png"
  echo "out/$1.webp"
}

R=Repeaters/AppStore/Screenshots/captures
RW=Repeaters/AppStore/Website/captures
render repeaters/dark        "back=$R/1-upcoming.png&front=$R/6-dark.png"
render repeaters/item        "back=$R/1-upcoming.png&front=$R/3-detail.png"
render repeaters/anytime     "back=$R/5-history.png&front=$R/4-anytime.png"
render repeaters/groups      "back=$RW/settings.png&front=$R/2-groups.png"
render repeaters/quick       "back=$R/3-detail.png&front=$RW/quick.png"
render repeaters/history     "back=$R/4-anytime.png&front=$R/5-history.png"
render repeaters/theme       "back=$RW/upcoming-pink.png&front=$RW/settings-pink.png"
render repeaters/backup      "back=$RW/settings.png&front=$RW/backup.png"
render repeaters/sync        "back=$R/ipad-1-upcoming.png&front=$R/1-upcoming.png&ipad"

M=Mediator/AppStore/Screenshots/captures
MW=Mediator/AppStore/Website/captures
render mediator/dark         "back=$M/1-up-next.png&front=$M/6-dark.png"
render mediator/up-next      "back=$M/5-finished.png&front=$M/1-up-next.png"
render mediator/discover     "back=$M/1-up-next.png&front=$M/2-discover.png"
render mediator/search       "back=$M/2-discover.png&front=$M/3-search.png"
render mediator/review       "back=$M/5-finished.png&front=$M/4-review.png"
render mediator/finished     "back=$M/4-review.png&front=$M/5-finished.png"
render mediator/import       "back=$M/5-finished.png&front=$MW/import.png"
render mediator/sources      "back=$M/3-search.png&front=$MW/sources.png"
render mediator/sync         "back=$M/ipad-1-up-next.png&front=$M/1-up-next.png&ipad"
