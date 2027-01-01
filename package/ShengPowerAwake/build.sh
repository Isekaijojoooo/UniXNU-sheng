#!/usr/bin/env bash
# Build the optional per-user companion separately from the boot image and Data seed.
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd)
out=${1:?Usage: bash build.sh OUTPUT.zip}
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
app="$work/ShengAwake.app"
mkdir -p "$app/Contents/MacOS"
cp "$src/Info.plist" "$app/Contents/"
xcrun clang -arch arm64 -mmacosx-version-min=14.0 -O2 -fobjc-arc \
  -framework Cocoa -framework IOKit "$src/ShengAwake.m" -o "$app/Contents/MacOS/ShengAwake"
codesign --force --sign - --timestamp=none "$app"
ditto -c -k --keepParent "$app" "$out"
