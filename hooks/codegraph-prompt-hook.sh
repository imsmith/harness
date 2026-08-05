#!/usr/bin/env bash
#
# Guard wrapper for `codegraph prompt-hook` (Claude Code UserPromptSubmit).
#
# WHY THIS EXISTS
#   codegraph v1.5.0's prompt-hook resolves a project root by walking UP from
#   cwd. Failing that, planFrontload() runs a DOWN-scan for indexed sub-projects
#   (the monorepo case, upstream #964) -- but only from a directory that
#   looksLikeProjectRoot(), i.e. one containing any of 17 workspace manifests.
#
#   A stray ~/package.json (55 bytes, left by an accidental `npm install
#   likec4` in $HOME) satisfies that check, so the scan runs from $HOME and
#   descends into 12 autofs/CIFS mounts (//10.10.1.27, //10.10.1.29 -- Music,
#   Movies, TV, Videos, audiobooks, Podcasts, pdfs, memes, syn-home, v2,
#   istaging, our-music). The scan is bounded by depth (4) and by MATCHES FOUND
#   (64) -- never by directories visited, wall clock, or filesystem boundary --
#   so with zero indexed dirs down there it never terminates. Each directory
#   costs an SMB round trip, the process parks in D-state, and the hook blows
#   its timeout: a 30s stall before EVERY prompt. Observed 7/9 UserPromptSubmit
#   runs timing out, all with cwd=$HOME.
#
#   Full write-up and repro: ~/codegraph-prompt-hook-bug/
#
#   NOTE: removing ~/package.json (+ ~/node_modules, ~/package-lock.json) also
#   fixes it, and is the narrower fix. This wrapper is kept as well because it
#   holds for ANY future stray manifest, in any directory.
#
#   The hook emits zero bytes when there is no index, so skipping it in that
#   case loses nothing. This wrapper does the same upward search codegraph
#   does, and only invokes the real hook when an index actually exists.
#
#   Remove this wrapper once upstream bounds its own scan (not fixed as of
#   v1.5.0, the latest release).

set -uo pipefail

payload=$(cat)

# Claude Code passes {prompt, cwd} on stdin; fall back to $PWD if absent.
cwd=$(printf '%s' "$payload" | jq -r '.cwd // empty' 2>/dev/null)
[ -n "$cwd" ] || cwd=$PWD
[ -d "$cwd" ] || exit 0

# Walk up looking for a real index. Stat-ing ancestors is cheap even on CIFS;
# it is the unbounded DOWNWARD walk that has to be avoided.
dir=$cwd
while :; do
  if [ -f "$dir/.codegraph/codegraph.db" ]; then
    printf '%s' "$payload" | codegraph prompt-hook
    exit $?
  fi
  parent=$(dirname "$dir")
  [ "$parent" = "$dir" ] && break
  dir=$parent
done

# No index above cwd -- nothing for codegraph to contribute.
exit 0
