#!/bin/bash
# Baut Qualle.app nach ~/Applications. Der Build-Ordner liegt außerhalb von iCloud, sonst hängt der Build.
set -euo pipefail
cd "$(dirname "$0")"
BUILD="$HOME/Library/Caches/qualle-build"
APP="$HOME/Applications/Qualle.app"

swift build -c release --scratch-path "$BUILD"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS"
cp "$BUILD/release/Qualle" "$APP/Contents/MacOS/Qualle"
cp Info.plist "$APP/Contents/Info.plist"
mkdir -p "$APP/Contents/Resources"
cp Qualle.icns "$APP/Contents/Resources/Qualle.icns"
codesign --force --sign - "$APP"
echo "$APP"
