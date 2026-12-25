#!/bin/bash
# Installs Miko on older Intel Macs that stay on macOS 12 (Monterey).
#   curl -fsSL https://raw.githubusercontent.com/TifeDiceeyy/miko-releases/main/install-macos12.sh | bash
# On macOS 13 or later use install.sh: it gets the newest Miko.
set -euo pipefail
main() {
  [ "$(uname)" = "Darwin" ] || { echo "This installer is for macOS."; exit 1; }
  major=$(sw_vers -productVersion | cut -d. -f1)
  [ "$major" -ge 12 ] || { echo "Miko needs macOS 12 or later. This Mac has $(sw_vers -productVersion)."; exit 1; }
  [ "$(uname -m)" = "x86_64" ] || { echo "This version is for Intel Macs. Update macOS, then use install.sh."; exit 1; }
  url="https://github.com/TifeDiceeyy/miko-releases/releases/download/v1.4.5/Miko-mac-intel-macos12.dmg"
  sum="6f8c62ac8c7ac6bdffba4c977eb77324d1b01740fe75ef7a400bb2621e256b5c"
  tmp=$(mktemp -d); mnt="$tmp/mnt"
  trap 'hdiutil detach "$mnt" -quiet >/dev/null 2>&1 || true; rm -rf "$tmp"' EXIT
  echo "Downloading Miko for macOS 12 (about 130 MB)..."
  curl -fL --progress-bar "$url" -o "$tmp/Miko.dmg"
  [ "$(shasum -a 256 "$tmp/Miko.dmg" | cut -c1-64)" = "$sum" ] || { echo "The download is incomplete or changed, so nothing was installed. Run this again."; exit 1; }
  hdiutil attach "$tmp/Miko.dmg" -nobrowse -readonly -quiet -mountpoint "$mnt"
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
}
main
