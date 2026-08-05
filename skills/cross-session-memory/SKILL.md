---
name: cross-session-memory
description: Use when the user references prior work you have no context for ("what did we do last week", "we were working on X", "where did I leave off"), when reconciling what you remember against what is actually in a repo, when a task spans multiple projects and you need a timeline, or when you need another project's status without switching to it. Reads the append-only session log and per-project status bookmarks written by /wrap.
---

# Cross-Session Awareness

Two persistent records live outside auto-loaded memory. Consult them on demand.

## Session log — start here

`~/.claude/session-log.md` is append-only, one line per session, written by the
`/wrap` skill. Format:

```text
YYYYMMDDTHH:MM TZ <project> <description>
```

`tail -30` is usually enough. This is the lighter read — prefer it for quick
orientation before pulling any project status file.

```bash
tail -30 ~/.claude/session-log.md
```

To scope to one project:

```bash
grep -i '<project>' ~/.claude/session-log.md | tail -20
```

## Per-project status bookmarks

`~/.claude/projects/<mangled-path>/memory/project_status.md` holds a "you are
here" bookmark, also written by `/wrap`.

The one for the **current cwd auto-loads** via that project's `MEMORY.md` — do
not re-read it, you already have it.

**Other projects' status files do not auto-load.** Read them explicitly when the
user asks about cross-project state, or when working portfolio-wide in
`~/github/`. The directory name is the absolute path with `/` replaced by `-`:

```bash
# ~/github/wagger -> -home-imsmith-github-wagger
cat ~/.claude/projects/-home-imsmith-github-wagger/memory/project_status.md
```

To find one without guessing the mangling:

```bash
ls ~/.claude/projects/ | grep -i wagger
```

## Order of operations

1. Session log first — cheap, gives the timeline and names the projects.
2. Only then pull specific `project_status.md` files the log points at.
3. Do not bulk-read every project's status. That is what the log exists to
   prevent.
