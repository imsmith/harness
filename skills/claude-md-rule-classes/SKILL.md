---
name: claude-md-rule-classes
description: Use before adding, editing, dating, or pruning any rule in a CLAUDE.md or AGENTS.md — including when the user asks you to "remember" a preference or correction globally, or when a correction's review date has come due. Defines the facts/preferences/corrections convention and what to do at review time.
---

# CLAUDE.md Rule Classes

Every rule in `CLAUDE.md` belongs to exactly one of three classes. Getting the
class right is what keeps the file from growing without bound.

## The three classes

**Facts** — environment, tooling, where things live. Permanent. No date.

**Preferences** — stack, voice, formatting. Permanent. No date.

**Corrections** — scar tissue from a specific past failure. These **carry an
origin date and a review date**, because they expire and nothing else will
notice that they have.

## Writing a correction

Format the attribution line as:

```markdown
*correction · origin YYYY-MM-DD (what happened) · review YYYY-MM-DD*
```

If the origin is unknown, say so honestly rather than inventing one:
`origin undated, recorded YYYY-MM-DD`. If it can be inferred from evidence, show
the evidence: `origin ≥2026-04-21 inferred (LikeC4 appears in the example list)`.

Name the incident. A correction whose cause is not recorded cannot be evaluated
at review time — it can only be kept out of superstition.

## At review time

**Delete first, then see what breaks.**

Not "re-read it and decide whether it still feels useful" — that test always
returns yes. Remove the rule, work without it, and let a recurrence be the thing
that restores it. A correction that never gets re-triggered was scar tissue
around a wound that had already healed.

## Read the full convention

```text
../../memory/claude-md-rule-classes.md
```

Resolve relative resource paths from this skill directory, not the process cwd.

## Placement

Keep unconditional rules in Claude's entry file. Put instructions triggered by
a format, language, directory or kind of prose in a skill. Claude discovers
installed skills automatically, so omit a skill index from its entry file.

Source: Claude's local `skills/claude-md-rule-classes/SKILL.md`, Placement
section, reconciled 2026-12-24 with the portable memory reference above.
