#!/bin/sh
# install.sh — installs the Design Machine Mac app into ~/Applications and opens it.
#
#   curl -fsSL https://raw.githubusercontent.com/shomoD9/design-machine-releases/main/install.sh | sh
#
# It downloads the latest release zip (built by make-app.sh --release in the private source repo and attached to a
# GitHub release), replaces any older copy, and opens the app. GM_URL overrides the download URL.
set -eu
URL="${GM_URL:-https://github.com/shomoD9/design-machine-releases/releases/latest/download/DesignMachine-mac-arm64.zip}"

[ "$(uname -s)" = Darwin ] || { echo "Design Machine runs on macOS only."; exit 1; }
[ "$(uname -m)" = arm64 ] || { echo "This build is for Apple-silicon Macs (M1 or later)."; exit 1; }

DEST="$HOME/Applications"
APP="$DEST/Design Machine.app"
TMP="$(mktemp -d)"
mkdir -p "$DEST"

echo "Downloading Design Machine..."
curl -fL --progress-bar "$URL" -o "$TMP/DesignMachine.zip"

# Keep the old copy aside until the new one is in place.
[ -d "$APP" ] && mv "$APP" "$TMP/previous.app"
ditto -x -k "$TMP/DesignMachine.zip" "$DEST"
echo "Installed $APP"

# The chat runs on the person's own agent CLI; say so now if neither is installed.
if ! command -v claude >/dev/null 2>&1 && ! command -v codex >/dev/null 2>&1; then
  echo "Design Machine chats through Claude Code or Codex. Install one of them:"
  echo "  Claude Code: https://claude.com/claude-code"
  echo "  Codex:       https://developers.openai.com/codex"
fi
[ -n "${GM_NO_OPEN:-}" ] || open "$APP"
