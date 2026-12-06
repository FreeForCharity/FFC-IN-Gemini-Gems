# Free For Charity — Gemini Helper

The Google Gemini side of the Free For Charity (FFC) skills pack, for US nonprofits
that work with [Free For Charity](https://freeforcharity.org). The Claude side lives in
[FFC-IN-Claude-Plugins](https://github.com/FreeForCharity/FFC-IN-Claude-Plugins).

## For charities

Open the **Free For Charity Helper** Gem in Gemini (link coming soon on
https://ffcadmin.org) and say what you need, for example:

- "I want to apply to Free For Charity. Where do I start?"
- "Help me set up my GitHub account."
- "Write a short news post about our food drive."

It works with a free Google account. It coaches you through FFC's prerequisites,
applying, and setting up your accounts, helps you write content, and drafts messages
to FFC. **It can't change your website.** Editing your site is done with Claude Pro
connected to GitHub; the Gem walks you through setting that up.

Stuck? Text Clarke Moyer at 520-222-8104.

## What's in this repo

| Path | What it is |
|---|---|
| `gem/instructions.md` | The Gem's instructions, pasted into Gemini |
| `gem/knowledge/` | The Gem's knowledge files, copied from the Claude pack |
| `scripts/sync-knowledge.sh` | Refreshes `gem/knowledge/` from FFC-IN-Claude-Plugins |

## Sources of truth

This repo restates FFC policy; it doesn't define it. `gem/knowledge/` is a copy of
`plugins/ffc-site-owner/skills/ffc-getting-started/references/` in FFC-IN-Claude-Plugins,
which follows FFC-IN-ffcadmin.org (`docs/application-prerequisites-inventory.md`,
`src/data/setup-guides.ts`, the `/site-owner` pages). Fix content there first, then run
`scripts/sync-knowledge.sh`. CI fails when the copy drifts.

## Publishing a change

1. Change `gem/instructions.md` or sync `gem/knowledge/`, by PR.
2. After merge, signed in to Gemini as the FFC Gemini account, open the Gem, paste the
   new instructions, and replace the knowledge files.
3. The Gem stays shared as "Anyone with the link", so the link never changes.

## Volunteers using a coding agent

The skills in FFC-IN-Claude-Plugins use the open `SKILL.md` format and can be used by
coding agents that support Agent Skills. Gemini CLI for free accounts was replaced by
Antigravity CLI in June 2026, so check that tool's docs for how to add skills.
