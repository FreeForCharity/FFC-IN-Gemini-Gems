# FFC-IN-Gemini-Gems

Public repo: the Google Gemini side of FFC's site-owner skills pack (a Gemini skill,
`skills/free-for-charity-helper/`; Gems were replaced by skills in Nov 2026).
Everything here is public; FFC admin tooling never goes here.

- `skills/free-for-charity-helper/references/` is a copy. Edit the source in FFC-IN-Claude-Plugins, then run
  `scripts/sync-knowledge.sh`. CI (`Check`) fails on drift.
- `SKILL.md` must keep FFC's rules: "Supported by Free For Charity" (never
  "a project of"); charities never order domains or touch DNS; no FFC WordPress
  hosting (point to InterServer's free nonprofit WordPress); editing the site needs
  Claude Pro + GitHub, the Gem only coaches; for complex problems, text Clarke Moyer
  at 520-222-8104; never handle passwords or codes.
- The skill `name` must stay `free-for-charity-helper` (Gemini needs lowercase-hyphen).
  Merges to `main` republish the zip on the `latest` release; charities upload it in
  Gemini under Skills.
- Conventional Commits; branch + PR to `main`.
