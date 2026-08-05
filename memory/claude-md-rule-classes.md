---
name: claude-md-rule-classes
description: The three-class convention (facts/preferences/corrections) now used in the global CLAUDE.md, and why corrections carry dates
metadata:
  type: feedback
---

The global `~/.claude/CLAUDE.md` classifies its rules into three kinds, stated in
a blockquote at the top of the file:

- **Facts** (environment, tooling, where things live) — permanent, undated.
- **Preferences** (stack, voice, formatting) — permanent, undated.
- **Corrections** — scar tissue from specific past failures. Each carries an
  origin date and a review date on an italic line under its heading.

Six corrections were dated on 2026-07-28, all reviewing 2026-10-28. Only one
origin date is real (Validate Against Real Ecosystem Tools → 2026-04-21, the
LikeC4 custom-validator defect); the rest are marked "origin undated, recorded
2026-07-28" because `~/.claude` is not a git repo and edit history was
unrecoverable.

**Why:** the corrections layer is a ratchet — every bad session adds a rule and
nobody ever deletes one. Each was true when written; many stop being true as
models change. Dates give them an expiry mechanism that nothing else provides.
The `/insights` report demonstrated the failure mode: it recommended adding three
rules that were already in CLAUDE.md, because it analyzes a rolling five-month
corpus that predates the fix.

**How to apply:** at review time, delete first and see what breaks — do not
re-justify. When adding a new rule, classify it; only corrections get dates.
Facts and preferences are never dated because they do not rot.

**Open:** `git init` in `~/.claude` was proposed and not yet done. Doing it means
future rule changes carry their own dates and this reconstruction never has to
happen again.
