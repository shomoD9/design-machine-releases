# Design Machine

Design Machine is a Mac app for making designed graphics by asking for them: YouTube thumbnails, posters, X and
newsletter images, Instagram carousels, covers, art prints and animated GIFs. You describe what you want in the
chat, your coding agent (Claude Code or Codex) draws it in code, and the result opens on a canvas where you can
drag elements, tune them with sliders, pin comments and export PNG or GIF.

The app can also install a skill, so Claude Code and Codex can use Design Machine from any folder.

This repository holds the releases only. The source code is private.

## Requirements

- A Mac with Apple silicon (M1 or later).
- [Claude Code](https://claude.com/claude-code) or [Codex](https://developers.openai.com/codex), installed and
  logged in. The app chats through one of them; it has no AI model of its own.

## Install

**Download:** get [DesignMachine.dmg](https://github.com/shomoD9/design-machine-releases/releases/latest/download/DesignMachine.dmg),
open it, and drag Design Machine into Applications.

**Or, in Terminal:**

```bash
curl -fsSL https://raw.githubusercontent.com/shomoD9/design-machine-releases/main/install.sh | sh
```

This puts the app in `~/Applications` and opens it. Run the same line again to update.

The app is signed with a Developer ID and notarized by Apple. The first time you open a downloaded copy, macOS
asks whether to open an app from the internet; click Open.

## Where your work goes

Pieces, chat history and dropped images live in `~/DesignMachine/`. To uninstall, delete the app; delete
`~/DesignMachine/` too if you want your pieces gone.

## Releases

Each [release](https://github.com/shomoD9/design-machine-releases/releases) has `DesignMachine.dmg` and
`DesignMachine-mac-arm64.zip` (the file the installer downloads). The app does not check for updates yet.
