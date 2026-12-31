#!/bin/bash
# Builds build/MusicBlocker.app using only Apple's own tools.
set -euo pipefail
cd "$(dirname "$0")"
app=build/MusicBlocker.app
rm -rf "$app"
mkdir -p "$app/Contents/MacOS"
cp Info.plist "$app/Contents/Info.plist"
swiftc -O main.swift -o "$app/Contents/MacOS/MusicBlocker"
# Ad-hoc signature (no developer account) with the hardened runtime on.
codesign --force --options runtime --sign - "$app"
codesign --verify --strict "$app"
echo "Built $app"
