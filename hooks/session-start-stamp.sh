#!/usr/bin/env bash
# SessionStart hook: stamp the session start time (epoch seconds) keyed by cwd,
# so the /wrap skill can compute elapsed session hours.
#
# Keyed by cwd slug (path with '/' -> '-'), matching the ~/.claude/projects/<slug>
# convention. This keeps concurrent sessions in different projects from clobbering
# each other. Does NOT re-stamp on "compact" (that would discard the real start).

input=$(cat)
source=$(printf '%s' "$input" | jq -r '.source // empty')

# Auto-compaction restarts the session mid-work; preserve the original start time.
[ "$source" = "compact" ] && exit 0

cwd=$(printf '%s' "$input" | jq -r '.cwd // empty')
[ -z "$cwd" ] && cwd="$PWD"
slug=$(printf '%s' "$cwd" | sed 's#/#-#g')

dir="$HOME/.claude/.session-starts"
mkdir -p "$dir"
date +%s > "$dir/$slug"
exit 0
