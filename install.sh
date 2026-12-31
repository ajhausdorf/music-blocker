#!/bin/bash
# Builds, installs to ~/Applications, and starts at login. No sudo needed.
set -euo pipefail
cd "$(dirname "$0")"
label=com.github.ajhausdorf.music-blocker
dest="$HOME/Applications/MusicBlocker.app"
plist="$HOME/Library/LaunchAgents/$label.plist"

./build.sh
launchctl bootout "gui/$UID/$label" 2>/dev/null || true
mkdir -p "$HOME/Applications" "$HOME/Library/LaunchAgents"
rm -rf "$dest"
cp -R build/MusicBlocker.app "$dest"

rm -f "$plist"
plutil -create xml1 "$plist"
plutil -insert Label -string "$label" "$plist"
plutil -insert ProgramArguments -json '[]' "$plist"
plutil -insert ProgramArguments.0 -string "$dest/Contents/MacOS/MusicBlocker" "$plist"
plutil -insert RunAtLoad -bool true "$plist"
# Restart after a crash, but stay closed after choosing Quit.
plutil -insert KeepAlive -json '{"SuccessfulExit":false}' "$plist"
plutil -insert LimitLoadToSessionType -string Aqua "$plist"
plutil -insert ProcessType -string Interactive "$plist"

# bootout can take a moment to finish, so retry briefly.
for _ in 1 2 3 4 5; do
  if launchctl bootstrap "gui/$UID" "$plist" 2>/dev/null; then
    echo "Installed and running."
    exit 0
  fi
  sleep 1
done
echo "Could not start the login item: $plist" >&2
exit 1
