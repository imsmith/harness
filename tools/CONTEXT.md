# Shared tools

`resources.tcl` is a local, harness-neutral utility. It requires Tcl 8.6 and
does not call a model, install software, or change external configuration.
Run it with `tclsh`; all paths resolve from the collection, not the caller's cwd.

## Inputs and operations

- `catalog skills|commands|hooks|tools|agents`: one Tcl dictionary per resource,
  containing its exact relative path. Skill descriptions are not bulk-loaded.
- `read PATH`: print one resource within the collection; symlink traversal and
  absolute paths are rejected.
- `memory record SCOPE PRODUCER SESSION`: read Markdown from stdin and write one
  immutable entry under `memory/entries/SCOPE/`, with provenance in the file.
- `memory list SCOPE`: list the published records for a scope.
- `session start PRODUCER SESSION CWD SOURCE`: record a session start under
  `state/sessions/`; `compact` preserves the original stamp.
- `cache path PRODUCER VERSION`: create/return a disposable namespace beneath
  `cache/`. This never relocates existing external caches.
- `adapter claude|codex|opencode|hermes|gemini`: render an inactive entry document on
  stdout using this collection's absolute path. No configuration is written.

- `icm.tcl stamp DESTINATION [STAGE ...]`: create a project area with the
  vault's Johnny Decimal roles (`00 Inbox`, `10 Context`, `20 Stages`,
  `30 Outputs`, `90 Provenance`, `99 Log`). Each stage becomes `21`, `22`, ...
  under `20 Stages`. Refuses a non-empty destination. Writes only the files it
  creates. Test: `tclsh tests/icm.test`.

- `activity.tcl`: no arguments. Writes `cache/activity/v1/index.html`, a
  read-only view of `session-log.md` grouped by project, plus live session
  starts from `state/sessions/`. Nothing else is written. Regenerate after
  each log update.

## Output and mutation boundaries

Scope, producer, and version are simple names (letters, digits, dots, underscores,
hyphens). Session identifiers have at most 100 UTF-8 bytes and no control
characters. They are encoded, not interpreted as paths. Separate
session IDs avoid collisions between sessions in the same project.

Memory entries publish atomically after the full record is written. Unique
entry names avoid concurrent append-to-one-file races. Promotion into curated
memory or context is a separate editing task, not an automatic writeback.

Errors exit nonzero. Runtime records and caches are ignored by Git. Nothing
executes files discovered in the catalog. Native model tool registration remains
a responsibility of the eventual harness, not of this file collection.

## Drift audit

Run `tclsh tools/audit.tcl` with Tcl 8.6 and Git. It emits a Tcl list per
finding. It reads the five native Markdown entry files in the README, selected
Claude skill entry files and local resources. It prints paths and classifications
only. It never runs a skill or writes settings. Findings are informational.

- `shared-route`, `prior-work-only`, `check-path` and `no-route` describe literal
  path matches. Relative links or references to another checkout need inspection.
  `inline-rule` identifies a repeated heading. Neither proves instruction loading
  or semantic agreement.
- `missing-shared` and `missing-native` identify absent required context,
  template, native entry or paired skill files. `unbaselined` flags additional
  authored skill paths for review.
- `identical`, `native-at-base`, `shared-at-base` and `both-changed` compare Git
  blob IDs against the recorded common ancestor. Divergence can be intentional.
- `duplicate-entry` and `variants` compare visible SKILL.md files with the same
  parent directory name. Neither classification covers supporting assets.

## Configuration review

The repository-root `harness` executable uses Tcl 8.6. Its diff command
requires a unified diff implementation. The optional config subcommands
use [the local Elixir bridge](config-review.exs) with Comn.Repo.File and
LLMAgent.Tools.ConfigJSON. They need a trusted LLMAgent checkout with
compiled test dependencies at `~/github/llmagent` or `LLMAGENT_ROOT`.
The runner uses Elixir from PATH or the machine's asdf installation
of Elixir 1.20.4 and Erlang 29.1.2. It starts a private Discovery registry
without the application, a model session or a mission ledger.

Use regular local JSON object files up to 64 KiB each and at most 32
levels deep. Duplicate keys fail. Arrays compare as ordered units.
Inventory returns leaf paths. Compare includes equal, changed and
one-sided keys. Conflicts shows only differing shared settings. Treat
key names as potentially sensitive. Use trusted files in stable directories.
The CLI cannot infer equivalent settings across unrelated schemas.
