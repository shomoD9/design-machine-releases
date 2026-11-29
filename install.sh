#!/bin/sh
# install.sh — installs the Design Machine Mac app and opens it.
#
#   curl -fsSL https://raw.githubusercontent.com/shomoD9/design-machine-releases/main/install.sh | sh
#
# It downloads the latest release zip (built by make-app.sh --release in the private source repo and attached to a
# GitHub release), quits the app if it is open, replaces the old copy, and opens the new one. The app goes in
# ~/Applications, or replaces the copy in /Applications when one was installed there from the DMG, so a Mac never
# ends up with two. GM_URL overrides the download URL; GM_NO_OPEN=1 skips opening the app.
set -eu
URL="${GM_URL:-https://github.com/shomoD9/design-machine-releases/releases/latest/download/DesignMachine-mac-arm64.zip}"

[ "$(uname -s)" = Darwin ] || { echo "Design Machine runs on macOS only."; exit 1; }
[ "$(uname -m)" = arm64 ] || { echo "This build is for Apple-silicon Macs (M1 or later)."; exit 1; }

# Where the app goes: an existing DMG install in /Applications is updated in place; otherwise ~/Applications.
DEST="$HOME/Applications"
if [ -d "/Applications/Design Machine.app" ] && [ -w /Applications ]; then DEST=/Applications; fi
APP="$DEST/Design Machine.app"
TMP="$(mktemp -d)"
mkdir -p "$DEST"

# If anything fails after the old copy is moved aside, put it back; on success the temp folder is gone already.
restore() { if [ -d "$TMP/previous.app" ] && [ ! -d "$APP" ]; then mv "$TMP/previous.app" "$APP"; fi; }
trap restore EXIT

echo "Downloading Design Machine..."
curl -fL --progress-bar "$URL" -o "$TMP/DesignMachine.zip"

# Quit the app if it is open, so it is not replaced while running; give it ten seconds to close.
if pgrep -f "$APP/Contents/MacOS/" >/dev/null 2>&1; then
  echo "Quitting Design Machine..."
  osascript -e 'tell application "Design Machine" to quit' >/dev/null 2>&1 || true
  i=0
  while pgrep -f "$APP/Contents/MacOS/" >/dev/null 2>&1; do
    i=$((i + 1))
    if [ "$i" -gt 20 ]; then echo "Design Machine is still open. Quit it, then run this again."; exit 1; fi
    sleep 0.5
  done
fi

# Keep the old copy aside until the new one is in place, then drop it with the download.
if [ -d "$APP" ]; then mv "$APP" "$TMP/previous.app"; fi
ditto -x -k "$TMP/DesignMachine.zip" "$DEST"
rm -rf "$TMP"
echo "Installed $APP"

# The chat runs on the person's own agent CLI; say so now if neither is installed.
if ! command -v claude >/dev/null 2>&1 && ! command -v codex >/dev/null 2>&1; then
  echo "Design Machine chats through Claude Code or Codex. Install one of them:"
  echo "  Claude Code: https://claude.com/claude-code"
  echo "  Codex:       https://developers.openai.com/codex"
fi
[ -n "${GM_NO_OPEN:-}" ] || open "$APP"
