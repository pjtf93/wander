#!/bin/sh
# Builds dist/Wander.app and dist/Wander-mac.zip from the current source.
set -eu
cd "$(dirname "$0")/.."

work=$(mktemp -d)
app="$work/Wander.app"
icons="$work/Wander.iconset"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources" "$icons" dist

blood build wander.main -o "$app/Contents/MacOS/wander"
cp macos/Info.plist "$app/Contents/Info.plist"

for size in 16 32 128 256 512; do
    sips -z $size $size macos/icon.png --out "$icons/icon_${size}x${size}.png" >/dev/null
    twice=$((size * 2))
    sips -z $twice $twice macos/icon.png --out "$icons/icon_${size}x${size}@2x.png" >/dev/null
done
iconutil -c icns "$icons" -o "$app/Contents/Resources/Wander.icns"

# "-" signs without an Apple account: enough to run, not enough to skip the first-launch warning.
codesign --force --sign "${SIGN_AS:--}" "$app"
codesign --verify --strict "$app"

# Replace the last build in place, without deleting anything outside dist.
rsync -a --delete "$app/" dist/Wander.app/
ditto -c -k --keepParent dist/Wander.app dist/Wander-mac.zip
echo "made dist/Wander.app and dist/Wander-mac.zip"
