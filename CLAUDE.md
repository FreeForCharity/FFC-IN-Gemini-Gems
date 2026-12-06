# FFC-IN-Gemini-Gems

Public repo: the Google Gemini side of FFC's site-owner skills pack (a shared Gem).
Everything here is public; FFC admin tooling never goes here.

- `gem/knowledge/` is a copy. Edit the source in FFC-IN-Claude-Plugins, then run
  `scripts/sync-knowledge.sh`. CI (`Check`) fails on drift.
- `gem/instructions.md` must keep FFC's rules: "Supported by Free For Charity" (never
  "a project of"); charities never order domains or touch DNS; no FFC WordPress
  hosting (point to InterServer's free nonprofit WordPress); editing the site needs
  Claude Pro + GitHub, the Gem only coaches; for complex problems, text Clarke Moyer
  at 520-222-8104; never handle passwords or codes.
- The Gem is owned by FFC's Gemini account and shared "Anyone with the link". After a
  merge, re-paste the instructions and knowledge files into the Gem.
- Conventional Commits; branch + PR to `main`.
