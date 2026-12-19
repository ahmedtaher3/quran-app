#!/bin/sh
# Renders frame.html for every screen and language:
#   ios/<lang>-NN-<screen>.png      1320x2868 (App Store 6.9")
#   ios63/<lang>-NN-<screen>.png    1206x2622 (App Store 6.1"/6.3")
#   android/<lang>-NN-<screen>.png  1080x2160 (Google Play phone)
# Usage: store/screenshots/v2.4/render.sh [lang ...]   (default: ar en)
set -e
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
SCREENS="word listen seerah ramadan mushaf home prayer azkar khatma"
LANGS="${*:-ar en}"
mkdir -p ios ios63 android
for l in $LANGS; do
  [ -d "raw/$l" ] || { echo "no raw/$l, skipped"; continue; }
  n=0
  for s in $SCREENS; do
    n=$((n + 1))
    for t in "ios 1320,2868" "ios63 1206,2622" "android 1080,2160"; do
      set -- $t
      "$CHROME" --headless=new --disable-gpu --hide-scrollbars \
        --force-device-scale-factor=1 --window-size="$2" \
        --virtual-time-budget=3000 --allow-file-access-from-files \
        --screenshot="$PWD/$1/$l-0$n-$s.png" \
        "file://$PWD/frame.html?l=$l&s=$s" >/dev/null 2>&1
    done
    echo "$l $n $s"
  done
done
