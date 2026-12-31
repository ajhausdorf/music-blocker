#!/bin/bash
set -euo pipefail
label=com.github.ajhausdorf.music-blocker
launchctl bootout "gui/$UID/$label" 2>/dev/null || true
rm -f "$HOME/Library/LaunchAgents/$label.plist"
rm -rf "$HOME/Applications/MusicBlocker.app"
echo "Removed."
