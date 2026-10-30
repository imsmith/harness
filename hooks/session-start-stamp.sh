#!/usr/bin/env bash
# Inactive JSON boundary adapter. Writes only into this collection's state/.
# Usage: session-start-stamp.sh PRODUCER < payload.json
set -euo pipefail

producer=${1:?usage: session-start-stamp.sh PRODUCER}
input=$(cat)
source=$(printf '%s' "$input" | jq -er '.source // "startup" | select(type == "string")')
[ "$source" = compact ] && exit 0
session=$(printf '%s' "$input" | jq -er '.session_id | select(type == "string" and length > 0)')
cwd=$(printf '%s' "$input" | jq -er '.cwd | select(type == "string" and length > 0)')
hook_dir=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
tclsh "$hook_dir/../tools/resources.tcl" session start "$producer" "$session" "$cwd" "$source" >/dev/null
