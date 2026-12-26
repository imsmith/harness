# Shared harness working set

Use this checkout to manage one [shared context](CONTEXT.md) and
[12 task procedures](skills/shared.tcldata) for five harnesses.

## Daily use

```bash
cd ~/config/harness
./harness status
./harness skills
./harness skill debugging
./harness validate
./harness preview codex
./harness diff
./harness sync
```

Edit [preferences](context/preferences.md), [environment rules](context/environment.md)
or the appropriate procedure once. Clients read those files by path. Open a
fresh session to pick up changes. Only changes to the [entry template](adapters/entry.md)
or checkout path require another sync. Review the diff first. Plain sync
previews changes. Use `./harness sync --apply` only for an authorized update.
The command prints a private backup path and a guarded restore command.
See the [adapter contract](adapters/CONTEXT.md) for limits and recovery.

## Discover operations

From this checkout, try a real target before invoking an operation.

```bash
./harness look --goal agent
./harness recon comn --provider Comn.Repo.File
./harness choices README.md --require sha256
./harness act read README.md --provider scoped.file.native --json
./harness choices entries
./harness act audit entries
./harness act list jobs
```

The first two commands inspect declarations. The file commands find eligible
readers and return the selected reader's bytes and receipt. The foreground
audit prints its findings immediately. Use the background job below for a
saved report. See [targets, guarantees and privacy](tools/CONTEXT.md#discoverable-operations)
and the [original design](memory/discoverable-operations.md).

## Run a background audit

```bash
./harness job submit audit
./harness jobs
./harness job status ID
./harness job results ID
```

Use the printed ID in any later shell on this machine. The audit runs
under the systemd user manager and records its report in a private job
directory. See the [walkthrough and integration review](memory/operational-readiness.md)
for prerequisites, interruption handling and limits.

## Compare JSON configurations

```bash
./harness config inventory left.json
./harness config compare left.json right.json
./harness config conflicts left.json right.json
```

Use two versions of the same schema. Comn reads local files and LLMAgent
dispatches the comparison under an explicit policy. Output contains key
paths and statuses. Key names may be sensitive. This command never merges
settings. See [dependencies and limits](tools/CONTEXT.md#configuration-review).

## Design and provenance

The [numbered skill guide](SKILLS.md) preserves the import snapshot.
The [recommendations](memory/skill-recommendations.md) explain how the
shared set was chosen. See [discoverable operations](memory/discoverable-operations.md)
and the [implementation map](memory/operation-implementation-map.md) for the runtime work.

The [architecture gap review](memory/harness-gap-review.md) traces a job across clients, delegation, interruption and recovery.
The [scheduling and policy review](memory/scheduling-and-policy.md) covers alternative plans, resource reservations and policy set operations.
The [parallel mission review](memory/parallel-missions.md) covers concurrent branches, automatic plan changes and distributed ownership.
The [OTP coordination inventory](memory/otp-coordination.md) maps BEAM facilities and Comn logical clocks to mission recovery.

## Where to make a change

| Intent | Start here |
| --- | --- |
| Change a shared preference or discovery rule | [context](context/) for shared policy. Check native references with the audit |
| Change an authored procedure | [skills](skills/) under version control. Compare the native copy before merging edits. |
| Inspect an imported package | [library](library/) and [import records](provenance/SOURCES.md). Preserve variants and attribution. |
| Change what a particular harness actually loads | Inspect its native entry file below. Editing a template here has no effect on its own. |
| Understand a root-level config or runtime directory | Check `git ls-files` first. The original runtime files are archived locally. |

## Active entry files

| Harness | Native entry | Local verification |
| --- | --- | --- |
| Claude Code | `~/.claude/CLAUDE.md` | Read on CLI startup |
| Codex | `~/.codex/AGENTS.md` | Read on CLI startup and visible in T3 instructions |
| OpenCode | `~/.config/opencode/AGENTS.md` | Read by `~/.opencode/bin/opencode` |
| Hermes | `~/.hermes/SOUL.md` | Read by offline prompt-size inspection |
| Gemini | `~/.gemini/GEMINI.md` | Read on CLI startup |

On 2026-12-25 the five entries received a shared routing section while
preserving all previous text. Local checks watched the bound entry files
for access under isolated homes without network access. This tests native
file loading. Model compliance and tool availability vary by session.
The system OpenCode launcher was a postinstall placeholder on this machine.
Use the working executable in the table.

## Checking drift

Run `tclsh tools/audit.tcl` for a read-only comparison. It checks the five
entry files above, eight authored Claude skills and the shared skill catalog.
See [audit interpretation](tools/CONTEXT.md#drift-audit) for limits.

The Claude checkout and this collection share an August base at `3fdd151`.
Three authored skills still match. Four Claude files remain at that base
while their shared versions use portable references or shared memory.
Both sides changed [rule placement](skills/claude-md-rule-classes/SKILL.md).
The shared version incorporates Claude's conditional placement guidance
and retains the portable memory path. The audit still reports both changed
because their text differs.

## Local archive and recovery

The [October import](provenance/SOURCES.md) retained its source files. On
December 24, 134 original files and directories were moved under
`.legacy-20261224/files/`, preserving their relative paths. This includes the
old native settings, runtime state and extra skill trees. All 94 extra skill
entry files matched their library copies. The import catalog then listed 139 entries,
including nine names with [distinct variants](provenance/skill-variants.md).
Package assets were preserved without assuming equivalence.

**Keep the archive private.** It contains credentials and session data. Its
parent is owner-only and Git ignores it. To recover an item, read the local
`.legacy-20261224/paths.tcldata` as one Tcl list per line. Each line names
one original path relative to this root. Move the corresponding item from
the archive back only if the destination is vacant. Restoring skill trees
will reintroduce duplicate catalog entries. The archive is on the same disk
and does not provide an independent backup.

The separate `hermes-agent/` repository and project-local `.claude/` stayed
in place. The archive occupies about 3.5 GiB and Hermes about 3.7 GiB.
Use Git to transfer the authored collection. Copying the entire directory
would also transfer private data.

## Resource organization

- `context/`: shared SOUL, preferences, environment facts, and corrections.
- `skills/`: authored procedures, including shared-memory access.
- `library/skills/`: preserved installed and synced skill packages, retaining
  their assets, licenses where present, and distinct variants.
- `library/extensions/`: plugin packages (five authored, five installed from
  marketplaces at their installed versions), exposed by the same catalog.
- `commands/`, `hooks/`, `tools/`, `agents/`: explicit workflows, event handlers,
  executable utilities, and role definitions.
- `memory/`: curated notes plus private native snapshots and new shared records.
- `workspaces/`: ICM workflows with separate, Git-ignored run artifacts.
- `adapters/`: shared entry template and activation contract.
- `cache/`: one disposable root with producer/version namespaces.
- `state/`: local session bookkeeping, separate from memory and caches.
- `provenance/`: original context, source inventory, checksums, and import notes.

## Use locally

These commands read the collection and do not connect a harness:

```bash
tclsh tools/resources.tcl catalog skills
tclsh tools/resources.tcl catalog commands
tclsh tools/resources.tcl catalog hooks
tclsh tools/resources.tcl catalog tools
tclsh tools/resources.tcl read context/SOUL.md
tclsh tools/resources.tcl adapter codex
```

The interface also records memory, starts session bookkeeping, and allocates
cache namespaces. Read [the tool contract](tools/CONTEXT.md) for those operations.
The low-level resource commands stay inside this collection. Only the
explicit sync and restore commands above write native entries.

## What was consolidated

The larger source working set at `~/config/harness` contained resources absent
from the tracked checkout. Its installed skill packages and five authored
plugin packages are now preserved here. The catalog includes both the original
authored skills and imported packages; duplicate names retain distinct paths.

The newer source session ledger replaces the older tracked snapshot; both
original versions remain in provenance. Native project memory notes and the
native memory database were copied into `memory/native/` without interpretation.
They are private, Git-ignored snapshots, not a live memory synchronization system.

Known disposable cache directories, model catalogs, statistics caches, and
plugin caches were copied into `cache/legacy-consolidated/v1/`. The legacy
namespace preserves ambiguous producer ownership rather than guessing. New
producers use their own names and format versions. Source files were not moved
or altered. Cache payloads and native memory are local copies and do not travel
with a Git clone. Both snapshot directories were present in the original
`~/config/t3/worktrees/harness/t3-b63dc8c3` worktree and absent from the main
checkout at inspection. Check them before retiring that worktree.
[Import manifests](provenance/SOURCES.md) record their origins.

## Compatibility boundaries

File discovery and shared storage work without a native plugin system. Reading
an entry template does not register slash commands, model tools, or lifecycle
hooks. Those require a later, explicitly requested integration task.

Imported packages are preserved source material, not certified portable skills.
Some refer to native tool names, plugin-root variables, absolute paths, external
services, or unavailable dependencies. Inspect the selected package before use.
Do not execute all packages as a validation exercise. The current scope does
not replace native authentication, provider settings, or permission enforcement.

The shared session hook now uses producer and session identity instead of cwd,
and writes to this collection. The old `/wrap` plugin still expects native
paths; its preserved copy is not silently rewired. The shared memory procedure
is the portable path for new records.

## Validation

```bash
tclsh tests/resources.test
```

Tests cover path boundaries, concurrent memory publication, distinct sessions
in the same directory, compaction, cache namespaces, JSON hook input, and
adapter rendering. They use temporary fixtures, never live harness directories.
The resource tool needs Tcl 8.6; the JSON hook adapter also needs Bash and jq.

The template is [Interpretable Context Methodology](https://github.com/RinDig/Interpretable-Context-Methodology),
found in Ian's stars. This collection adopts its canonical sources, selective
loading, and inputs/process/outputs structure. The staged project-room workflow
is an application of that pattern, not a general requirement to stage all work.
