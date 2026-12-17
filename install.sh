#!/bin/bash
# Installs (or updates) Miko on macOS 12+ (Apple silicon or Intel).
#   curl -fsSL https://raw.githubusercontent.com/TifeDiceeyy/miko-releases/main/install.sh | bash
set -euo pipefail
[ "$(uname)" = "Darwin" ] || { echo "This installer is for macOS. On Windows use install.ps1."; exit 1; }
major=$(sw_vers -productVersion | cut -d. -f1)
[ "$major" -ge 12 ] || { echo "Miko needs macOS 12 or later."; exit 1; }
url="https://github.com/TifeDiceeyy/miko-releases/releases/latest/download/Miko-mac-universal.dmg"
tmp=$(mktemp -d); mnt="$tmp/mnt"
trap 'hdiutil detach "$mnt" -quiet >/dev/null 2>&1 || true; rm -rf "$tmp"' EXIT
echo "Downloading Miko (about 245 MB)..."
curl -fL --progress-bar "$url" -o "$tmp/Miko.dmg"
hdiutil attach "$tmp/Miko.dmg" -nobrowse -quiet -mountpoint "$mnt"
osascript -e 'quit app "Miko"' >/dev/null 2>&1 || true
dest="/Applications"; [ -w "$dest" ] || dest="$HOME/Applications"; mkdir -p "$dest"
rm -rf "$dest/Miko.app"
ditto "$mnt/Miko.app" "$dest/Miko.app"
xattr -dr com.apple.quarantine "$dest/Miko.app" 2>/dev/null || true
echo "Miko is installed in $dest. Opening it now."
open "$dest/Miko.app"
echo
echo "Next: in Miko, press 'Sign in with your browser' and approve the code on the website."
echo "No account yet? Create one at https://facemeifaceyou.space/signup"
