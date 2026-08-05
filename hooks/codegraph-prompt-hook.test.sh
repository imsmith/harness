#!/usr/bin/env bash
# Regression test for the codegraph prompt-hook stall.
# Usage: test-prompt-hook.sh <command-to-test> [args...]
#   e.g. test-prompt-hook.sh codegraph prompt-hook
#        test-prompt-hook.sh bash ~/.claude/hooks/codegraph-prompt-hook.sh

set -uo pipefail

HOOK=("$@")
REPO=/home/imsmith/github/animated-giggle
TMPOUT=$(mktemp)
fails=0

run() { # name  cwd  max_ms  expect(empty|nonempty)
  local name=$1 cwd=$2 max=$3 expect=$4 s e ms rc bytes
  s=$(date +%s%N)
  printf '{"prompt":"how does indexing work","cwd":"%s"}' "$cwd" \
    | timeout 40 "${HOOK[@]}" >"$TMPOUT" 2>/dev/null
  rc=$?
  e=$(date +%s%N); ms=$(( (e - s) / 1000000 ))
  bytes=$(wc -c <"$TMPOUT")

  local verdict=PASS
  [ "$ms" -gt "$max" ] && verdict=FAIL
  [ "$expect" = nonempty ] && [ "$bytes" -eq 0 ] && verdict=FAIL
  [ "$expect" = empty ] && [ "$bytes" -ne 0 ] && verdict=FAIL
  [ "$rc" -ne 0 ] && verdict=FAIL
  [ "$verdict" = FAIL ] && fails=$((fails + 1))

  printf '%-6s %-34s %6sms (max %sms) exit=%s bytes=%s\n' \
    "$verdict" "$name" "$ms" "$max" "$rc" "$bytes"
}

mkdir -p "$REPO/sub/deep"

run "unindexed \$HOME (the bug)"     /home/imsmith          2000 empty
run "unindexed /tmp"                 /tmp                   2000 empty
run "unindexed CIFS mount"           /home/imsmith/Music    2000 empty
run "indexed repo root"              "$REPO"                5000 nonempty
run "indexed repo subdir"            "$REPO/sub/deep"       5000 nonempty

rmdir "$REPO/sub/deep" "$REPO/sub" 2>/dev/null
rm -f "$TMPOUT"

echo
if [ "$fails" -eq 0 ]; then echo "ALL PASS"; else echo "$fails FAILED"; fi
exit $((fails > 0))
