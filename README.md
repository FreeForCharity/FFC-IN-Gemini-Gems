# Free For Charity — Gemini Helper

The Google Gemini side of the Free For Charity (FFC) skills pack, for US nonprofits
that work with [Free For Charity](https://freeforcharity.org). The Claude side lives in
[FFC-IN-Claude-Plugins](https://github.com/FreeForCharity/FFC-IN-Claude-Plugins).

## For charities

1. Download **[free-for-charity-helper.zip](https://github.com/FreeForCharity/FFC-IN-Gemini-Gems/releases/download/latest/free-for-charity-helper.zip)**.
2. In Gemini (gemini.google.com), open **Skills**, choose to upload a skill, and pick
   the zip.
3. Start a chat and say what you need, for example "I want to apply to Free For
   Charity. Where do I start?" or "Write a short news post about our food drive."

The helper coaches you through FFC's prerequisites, applying, and setting up your
accounts, helps you write content, and drafts messages to FFC. **It can't change your
website.** Editing your site is done with Claude Pro connected to GitHub; the helper
walks you through setting that up. Gemini skills need you to be 18 or older and signed
in.

Stuck? Text Clarke Moyer at 520-222-8104.

## What's in this repo

| Path | What it is |
|---|---|
| `skills/free-for-charity-helper/SKILL.md` | The skill's instructions |
| `skills/free-for-charity-helper/references/` | Reference files, copied from the Claude pack |
| `scripts/sync-knowledge.sh` | Refreshes `references/` from FFC-IN-Claude-Plugins |
| `scripts/build-zip.sh` | Builds the zip charities upload |

CI checks the references against the Claude pack on every PR and weekly, builds the
zip, and on each merge to `main` replaces the zip on the
[`latest` release](https://github.com/FreeForCharity/FFC-IN-Gemini-Gems/releases/tag/latest).

## Sources of truth

This repo restates FFC policy; it doesn't define it. `references/` is a copy of
`plugins/ffc-site-owner/skills/ffc-getting-started/references/` in FFC-IN-Claude-Plugins,
which follows FFC-IN-ffcadmin.org (`docs/application-prerequisites-inventory.md`,
`src/data/setup-guides.ts`, the `/site-owner` pages). Fix content there first, then run
`scripts/sync-knowledge.sh`.

## History

This started as a shared Gemini Gem. Google replaced Gems with skills in
November 2026 (personal Gems read-only Nov 17, removed Dec 17), so it ships as a skill.
The repo keeps its original name so links keep working.
