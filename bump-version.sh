#!/bin/bash
# Stamp a new build so home-screen apps notice the update. Run before ~/bin/publish trevor-andrew-surf-club-haus.
cd "$(dirname "$0")" || exit 1
B=$(date +%Y%m%d-%H%M%S)
printf '{"v":"%s"}\n' "$B" > version.json
sed -i '' "s/^const BUILD = '[^']*';/const BUILD = '$B';/" index.html
echo "build $B"
