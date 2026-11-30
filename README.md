# Design Machine

Design Machine is a Mac app for making designed graphics by asking for them: YouTube thumbnails, posters, X and
newsletter images, Instagram carousels, covers, art prints and animated GIFs. You describe what you want in the
chat. Your coding agent (Claude Code or Codex) asks what it needs, draws it in code and hands back a round beside
the chat. Mark each render Yes, Maybe or No, comment on it, or tweak it with its sliders, and the agent makes the
next round. Export saves PNG or GIF.

The app can also install a skill, so Claude Code and Codex can use Design Machine from any folder. From Claude Code,
each round then shows up as a Claude artifact in your conversation, with the same Comments and Tweaks.

This repository holds the releases only. The source code is private.

## Requirements

- A Mac with Apple silicon (M1 or later).
- [Claude Code](https://claude.com/claude-code) or [Codex](https://developers.openai.com/codex), installed and
  logged in. The app chats through one of them, and calls them Claude and ChatGPT; it has no AI model of its own.

## Install

**Download:** get [DesignMachine.dmg](https://github.com/shomoD9/design-machine-releases/releases/latest/download/DesignMachine.dmg),
open it, and drag Design Machine into Applications.

**Or, in Terminal:**

```bash
curl -fsSL https://raw.githubusercontent.com/shomoD9/design-machine-releases/main/install.sh | sh
```

This puts the app in `~/Applications` and opens it. If you installed from the DMG, it updates that copy in
`/Applications` instead. Run the same line again to update; it quits the app first if it's open.

The app is signed with a Developer ID and notarized by Apple. The first time you open a downloaded copy, macOS
asks whether to open an app from the internet; click Open.

## Where your work goes

Your work lives in `~/DesignMachine/`: folders of pieces, each piece with its chat and rounds, plus `brands/` and
`inbox/` for dropped images. Coming from 0.1? On first launch the app offers to file your old pieces into folders,
and can undo it. To uninstall, delete the app; delete `~/DesignMachine/` too if you want your pieces gone.

## Releases

Each [release](https://github.com/shomoD9/design-machine-releases/releases) has `DesignMachine.dmg` and
`DesignMachine-mac-arm64.zip` (the file the installer downloads). The app does not check for updates yet.
