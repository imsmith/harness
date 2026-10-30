---
name: wrap
description: This skill should be used when the user types "/wrap", "wrap up", "wrap this session", "save progress", "bookmark this", or asks to summarize and save the current session for later resumption. Summarizes session work, updates memory, appends to a central session log, and creates a resumption bookmark.
---

# Session Wrap

Wrap up the current session by summarizing work done, persisting state for resumption, and logging the session to a central log file.

## Procedure

Execute these steps in order. Do not skip steps.

### Step 1: Assess the Session

Review the full conversation to identify:

- **What was worked on** — files changed, features built, bugs investigated, decisions made
- **Current state** — is the work complete, in-progress, or blocked?
- **Open threads** — anything discussed but not acted on, questions raised but unanswered
- **Key decisions** — architectural choices, trade-offs accepted, approaches rejected and why

### Step 2: Read Configuration

Check for the plugin configuration file at `~/.claude/session-wrap.local.md`. If it exists, read it for:

```yaml
---
log_file: ~/.claude/session-log.md   # central log file path
---
```

If the file does not exist, use defaults:
- `log_file`: `~/.claude/session-log.md`

Derive the **project name** using this priority:
1. The basename of the current working directory
2. Fall back to the git remote name if available

### Step 3: Update Memory

Using the project's memory system (`~/.claude/projects/<project-path>/memory/`):

- **Create or update a `project_status.md` memory** (type: `project`) capturing the current state of work — what's done, what's in progress, what's next. This replaces any previous status bookmark so there's always exactly one current-state memory per project.
- **Create any other memories warranted by the session** — new user preferences discovered (type: `feedback`), project context learned (type: `project`), external references mentioned (type: `reference`). Follow the standard memory rules: don't duplicate, don't store what's derivable from code or git.

### Step 4: Compute Session Hours

The `SessionStart` hook (`~/.claude/hooks/session-start-stamp.sh`) stamps the session
start time, in epoch seconds, to `~/.claude/.session-starts/<slug>`, where `<slug>` is
the current working directory with every `/` replaced by `-` (the same convention as
`~/.claude/projects/<slug>`).

Compute elapsed wall-clock hours and confirm with the user:

```bash
slug=$(printf '%s' "$PWD" | sed 's#/#-#g')
f="$HOME/.claude/.session-starts/$slug"
if [ -f "$f" ]; then
  start=$(cat "$f"); now=$(date +%s)
  awk -v s="$start" -v n="$now" 'BEGIN{ printf "%.2f\n", (n-s)/3600 }'
fi
```

Round the result to the nearest 0.25h. This is **wall-clock** time since the session
started (or since the last wrap — see Step 6), so it may include idle gaps. **Ask the
user to confirm or adjust** the figure before writing it — e.g. "Session clock reads
3.5h. Log that, or adjust?" Use their number.

If the start file is missing (hook didn't run, or pre-existing session), estimate the
focused hours from the scope of work and prefix with `~`, or ask the user directly.

### Step 5: Append to Session Log

Append a single line to the configured log file. Create the file if it doesn't exist.

**Format:**
```
YYYYMMDDTHH:MM TZ <project> <Nh> <description>
```

Generate the timestamp by running: `date +"%Y%m%dT%H:%M %Z"`. `<Nh>` is the confirmed
hours from Step 4 (e.g. `3.5h`, or `~2h` when estimated).

The description should be a single concise phrase (under 80 characters) capturing what
was accomplished or advanced in this session. Write it as a past-tense action phrase,
not a sentence.

**Examples:**
```
20260320T14:32 EDT avx-ms-sentinel 2.5h designed DCF terraform context document
20260319T09:15 EDT log-integration-engine 1.25h fixed syslog timestamp parsing for UTC offset
20260318T16:45 EDT home-infra 0.75h added Caddy reverse proxy config for vault sync
20260320T11:00 EDT avx-ms-sentinel ~3h reviewed test environment spec, identified DCR stream naming mismatch
```

Use the Bash tool to append (do not read and rewrite the file):
```bash
echo '<formatted line>' >> <log_file_path>
```

### Step 6: Reset the Session Clock

So that a later wrap in the same session measures only time since this wrap (rather
than double-counting), reset the start stamp to now:

```bash
slug=$(printf '%s' "$PWD" | sed 's#/#-#g')
date +%s > "$HOME/.claude/.session-starts/$slug" 2>/dev/null || true
```

### Step 7: Print Summary

Output a brief wrap-up to the user containing:

1. **Session summary** — 2-4 sentences covering what was done
2. **State** — complete / in-progress / blocked
3. **Resumption notes** — what to pick up next, any context that would be lost between sessions
4. **Log entry** — show the exact line that was appended to the log

Keep it tight. No headers, no bullet-point soup. A short paragraph and the log line.

## Configuration

To customize the log file location, create `~/.claude/session-wrap.local.md`:

```yaml
---
log_file: ~/Documents/work-log.md
---
```

## Design Notes

- The session log is append-only. Never modify or rewrite existing entries.
- The `project_status.md` memory is overwritten each wrap — it's a "you are here" marker, not a history. The session log provides the history.
- If no meaningful work was done in the session (e.g., just chatting or asking questions), still log it — use a description like "explored X" or "discussed approach for Y". Every session gets a line.
