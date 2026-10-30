# Shared hooks

Hooks are executable resources, not automatically registered lifecycle handlers.
No file in this directory is connected to a running harness.

## Session start

Canonical operation: `tools/resources.tcl session start PRODUCER SESSION CWD SOURCE`.
It writes only collection-local state. Session identity is independent of cwd.
Repeated starts preserve the first timestamp; compaction does not reset it.

`session-start-stamp.sh PRODUCER` is a JSON boundary adapter for payloads with
`session_id`, `cwd`, and optional `source`. It requires jq and Tcl. A missing
session ID is an error, not a reason to collapse sessions into one cwd slot.
Harnesses with other payloads can call the canonical operation directly after
extracting these fields. Adapter event support must be verified before wiring.

## CodeGraph prompt guard

`codegraph-prompt-hook.sh` accepts prompt/cwd JSON on stdin. It only invokes
CodeGraph when an index exists in the cwd's ancestry. This is a specific
workaround, with its incident and retirement condition in the script.

The existing `codegraph-prompt-hook.test.sh` is a historical machine-specific
integration test. Do not run it as a portable test: it touches an external repo
and mounts. Shared resource tests use isolated fixtures instead.

Native event names, stdout semantics, refusal behavior, and timeouts belong in
adapters. Shell availability does not imply native lifecycle registration.
