#!/bin/sh
# install.sh — installs Design Machine, for Claude Code, for Codex and as a Mac app.
#
#   curl -fsSL https://raw.githubusercontent.com/shomoD9/design-machine-releases/main/install.sh | sh
#
# It downloads the latest release zip (built by make-app.sh --release in the private source repo and attached to a
# GitHub release), replaces the old copy, and links the skill that Claude Code and Codex load (~/.claude/skills and
# ~/.agents/skills), so both can use it from any folder without the app being opened. If the app was open, it is quit
# first and opened again after. The app goes in ~/Applications, or replaces the copy in /Applications when one was
# installed there from the DMG, so a Mac never ends up with two. GM_URL overrides the download URL; GM_NO_SKILL=1
# leaves the skill out; GM_NO_OPEN=1 never opens the app.
set -eu
URL="${GM_URL:-https://github.com/shomoD9/design-machine-releases/releases/latest/download/DesignMachine-mac-arm64.zip}"

[ "$(uname -s)" = Darwin ] || { echo "Design Machine runs on macOS only."; exit 1; }
[ "$(uname -m)" = arm64 ] || { echo "This build is for Apple-silicon Macs (M1 or later)."; exit 1; }

# Where the app goes: an existing DMG install in /Applications is updated in place; otherwise ~/Applications.
DEST="$HOME/Applications"
if [ -d "/Applications/Design Machine.app" ] && [ -w /Applications ]; then DEST=/Applications; fi
APP="$DEST/Design Machine.app"
GRAPHIC="$APP/Contents/Resources/app/bin/graphic"
WAS_OPEN=
TMP="$(mktemp -d)"
mkdir -p "$DEST"

# If anything fails after the old copy is moved aside, put it back; on success the temp folder is gone already.
restore() { if [ -d "$TMP/previous.app" ] && [ ! -d "$APP" ]; then mv "$TMP/previous.app" "$APP"; fi; }
trap restore EXIT

echo "Downloading Design Machine..."
curl -fL --progress-bar "$URL" -o "$TMP/DesignMachine.zip"

# Stop what an agent may have left running in the background: the review sheets (`graphic serve`, up to 8 hours) and
# the renderer. They run on the app's own binary, so the check below would take them for the open app.
helpers() { pgrep -f "$APP/Contents/Resources/app/(bin/graphic.js serve|dist/main.js --queue)"; }
for pid in $(helpers); do kill "$pid" 2>/dev/null || true; done
i=0
while helpers >/dev/null && [ "$i" -lt 10 ]; do i=$((i + 1)); sleep 0.5; done

# Quit the app if it is open, so it is not replaced while running; give it ten seconds to close.
if pgrep -f "$APP/Contents/MacOS/" >/dev/null 2>&1; then
  WAS_OPEN=1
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

# Link the skill. It refuses to replace a real folder of the same name and says so; the install itself still stands.
SKILL=
if [ -z "${GM_NO_SKILL:-}" ]; then
  if "$GRAPHIC" skill --install >"${TMPDIR:-/tmp}/design-machine-skill.txt" 2>&1; then SKILL=1
  else echo "The skill was not linked:"; cat "${TMPDIR:-/tmp}/design-machine-skill.txt"; fi
  rm -f "${TMPDIR:-/tmp}/design-machine-skill.txt"
fi

# Design Machine runs on the person's own agent CLI; say so now if neither is installed.
if ! command -v claude >/dev/null 2>&1 && ! command -v codex >/dev/null 2>&1; then
  echo
  echo "Design Machine works through Claude Code or Codex. Install one of them:"
  echo "  Claude Code: https://claude.com/claude-code"
  echo "  Codex:       https://developers.openai.com/codex"
fi
if [ -n "$SKILL" ]; then
  echo
  echo "Start a new session in Claude Code or Codex and ask for what you want, for example:"
  echo "  Make a poster for our jazz night, Friday at 9 pm, The Courtyard."
fi
echo
echo "Or use the app: open \"$APP\""
if [ -n "$WAS_OPEN" ] && [ -z "${GM_NO_OPEN:-}" ]; then open "$APP"; fi
