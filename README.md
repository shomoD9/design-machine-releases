# Design Machine

Design Machine lets Claude Code and Codex make designed graphics on your Mac: posters, YouTube thumbnails, X and
newsletter images, Instagram posts and carousels, covers, art prints, animated GIFs and whole brands. You ask in the
chat. The agent draws the piece in code and hands back a round. Mark each render Yes, Maybe or No, comment on it, or
tweak it with its sliders, and the agent makes the next round.

[![How Design Machine works: a prompt becomes a program that draws a jazz poster, each word is checked, a comment changes the label colour and a slider changes the record size.](https://raw.githubusercontent.com/shomoD9/design-machine-releases/main/docs/how-it-works.gif)](https://design.statemachines.app/video/demo.mp4)

It works from the terminal or either agent's desktop app, and Design Machine has a Mac app of its own.

This repository holds the releases only. The source code is private.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/shomoD9/design-machine-releases/main/install.sh | sh
```

This puts the app in `~/Applications` and links its skill into `~/.claude/skills` and `~/.agents/skills`, where Claude
Code and Codex find it. Run the same line again to update.

Or download [DesignMachine.dmg](https://github.com/shomoD9/design-machine-releases/releases/latest/download/DesignMachine.dmg),
open it, drag Design Machine into Applications, open it, and click Install skill.

You need:

- A Mac with Apple silicon (M1 or later).
- [Claude Code](https://claude.com/claude-code) or [Codex](https://developers.openai.com/codex), installed and signed
  in. Design Machine has no AI model of its own.

## Use it in Claude Code or Codex

Start a new session in any folder and ask:

```
Make a poster for our jazz night, Friday at 9 pm, The Courtyard.
```

- The agent draws first and tells you what it assumed. Add "Interview me" and it asks before it draws. It always asks
  first when you start a brand, a series or a campaign.
- Claude Code shows each round as a private Claude artifact. Codex opens it in your browser, and so does Claude Code
  where it cannot make artifacts. Comment there, then go back to the chat and say so.
- Codex runs commands in a sandbox. It asks you once to let `graphic start` run outside it, which starts the renderer,
  and it asks again when it needs the network to find images.
- If the agent doesn't pick the skill up by itself, name it: `/design-machine` in Claude Code, `$design-machine` in Codex.

## Use the app

Open Design Machine and type what you want. It chats through Claude Code or Codex, and calls them Claude and ChatGPT.
Each round appears beside the chat, and Export saves PNG or GIF.

The app is signed with a Developer ID and notarized by Apple. The first time you open a downloaded copy, macOS asks
whether to open an app from the internet; click Open.

## Where your work goes

Your work lives in `~/DesignMachine/`: folders of pieces, each with its rounds, plus `brands/`. When an agent's sandbox
keeps it out of there, the piece goes in a folder inside the one you started the agent in.

To uninstall, delete the app, `~/.claude/skills/design-machine` and `~/.agents/skills/design-machine`. Delete
`~/DesignMachine/` too if you want your pieces gone.

## Releases

Each [release](https://github.com/shomoD9/design-machine-releases/releases) has `DesignMachine.dmg` and
`DesignMachine-mac-arm64.zip` (the file the installer downloads). The app does not check for updates yet.
