#!/bin/bash
# Installs (or updates) Miko on macOS 13+ (Apple silicon or Intel).
# Intel Macs on macOS 12 use install-macos12.sh instead.
#   curl -fsSL https://raw.githubusercontent.com/TifeDiceeyy/miko-releases/main/install.sh | bash
set -euo pipefail
[ "$(uname)" = "Darwin" ] || { echo "This installer is for macOS. On Windows use install.ps1."; exit 1; }
major=$(sw_vers -productVersion | cut -d. -f1)
if [ "$major" -eq 12 ] && [ "$(uname -m)" = "x86_64" ]; then
  echo "This version of Miko needs macOS 13 or later. Your Mac has macOS 12, so use this command instead:"
  echo
  echo "  curl -fsSL https://raw.githubusercontent.com/TifeDiceeyy/miko-releases/main/install-macos12.sh | bash"
  exit 1
fi
[ "$major" -ge 13 ] || { echo "Miko needs macOS 13 or later. Update macOS in System Settings, General, Software Update, then try again."; exit 1; }
url="https://github.com/TifeDiceeyy/miko-releases/releases/latest/download/Miko-mac-universal.dmg"
tmp=$(mktemp -d); mnt="$tmp/mnt"
trap 'hdiutil detach "$mnt" -quiet >/dev/null 2>&1 || true; rm -rf "$tmp"' EXIT
echo "Downloading Miko (about 227 MB)..."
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
