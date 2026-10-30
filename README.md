# Shared harness working set

One filesystem collection for context, memory, skills, commands, hooks, and
tools, organized using ICM's selective context loading and explicit workflow
contracts. Claude, Codex, OpenCode, and Hermes have inactive entry templates.
Nothing is installed or connected to them.

Start at [CONTEXT.md](CONTEXT.md). The shared context is authored independently
of any harness. The original files and import provenance remain inspectable.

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
- `adapters/`: reference entrypoints; rendering one prints text only.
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
Every mutation remains inside this collection. There is no install, activate,
link, or external cache migration operation.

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
with a Git clone; [import manifests](provenance/SOURCES.md) record their origins.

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
