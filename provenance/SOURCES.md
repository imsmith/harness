# Source provenance and scope

The source is `/home/imsmith/config/harness`, a consolidated working file set.
It is not treated as a connected runtime. Collection date: 2026-10-29.
No source file or external harness directory was modified by this consolidation.

## Records

- `tracked/`: original versions of files changed substantially by this work.
- `working-set/`: later CLAUDE.md, AGENTS.md, SOUL.md, and session-ledger snapshots.
- `imports.tcldata`: one Tcl dictionary per copied source file, with source and
  destination paths and SHA-256. Existing authored resources and excluded
  symlinks have explicit dispositions instead of duplicate copies.
- `runtime-imports.tcldata`: records for private native memory and disposable
  cache snapshots. Their payloads are Git-ignored. This is a copy inventory,
  not a continuous synchronization journal.
- `source-inventory.tcldata`: top-level names and types; contents are not read
  merely to produce this inventory. Source files remain at their original paths.
- `skill-variants.md`: duplicate skill names retained under distinct paths.

Read Tcl data with list/dictionary operations; never `source` these manifests.
Checksums describe the import event. Later intentional edits to canonical
resources need not match the original source checksum.

## Selection

Installed skill packages are preserved with their support files. Codex's
`.system` package folder is stored under `library/skills/codex-system/` so it is
visible in a neutral catalog. Internal Git directories, bytecode, dependency
trees, curator backups, usage counters, and filesystem links are not imported
as shared skills. The `standards-corpus` symlink is recorded without following
it outside the working set; the environment context retains the corpus locator.

The authored extension packages are beam-style-guard, codebase-forensics,
infra-preferences, session-wrap, and tufte-press. Their manifests and assets
are retained; no plugin is enabled or installed. Downloaded plugin caches are
kept as disposable snapshots instead of promoted into the authored library.

Native memory imports include project `memory/` directories and the memory
database snapshot, not entire project session transcripts. The consolidated
`memories/` directory had no records; it remains an unattributed native slot.
The database is retained as opaque data; no schema merge or native writeback
is implied. Shared new records use the documented file interface instead.

## Installed plugin packages

Five marketplace plugins that were installed in the source harness were copied
from `~/config/harness/plugins/cache/` at their installed versions:
superpowers 7.0.0, plugin-dev 0.1.1, frontend-design 1.1.1, ralph-loop 1.0.1,
and ponytail 4.9.0. They sit under `library/extensions/<name>/`, excluding
`.git`, `node_modules`, and bytecode. Their file-level checksums are not in
`imports.tcldata`; the source paths above are the record.

## Material retained only at source

Credentials, `.env`, authentication files, native provider settings, running
state formats, session databases/transcripts, cron tasks, and downloaded harness
binaries are not promoted into the shared behavioral layer. The original
tracked settings and statusline remain as inactive reference files.

`paste-cache`, file history, and backups can contain unique user work; their
names do not justify treating them as disposable. They remain at source.
Marketplace checkout metadata, plugin data, stores, and dependency trees also
remain at source. No cleanup or deletion was performed.

## Decisions requiring later review

The newer working-set CLAUDE.md omits some corrections present in the older
tracked version. Shared context follows the newer source and preserves both
versions for review. Correction review dates are retained rather than silently
renewed or used to delete instructions.

Hermes's default vendor identity was not made the identity of every harness.
The shared SOUL carries behavioral preferences; runtime identity stays truthful
to the actual runtime. Native formats remain at adapter and preserved-package
boundaries; the shared utility interface and manifests use Tcl.

## December 24 reconciliation

The 2026-12-24 cleanup preserved the original tracked Claude settings and
status line under `claude/` unchanged from `afc4e33`, following the
[earlier assessment](../memory/harness-distillation.md). The file
`claude/skill-base.tcldata` pairs each authored skill path with its Git blob
ID from `git ls-tree -r 3fdd151 skills`, the common Claude base. Update the
baseline only after establishing a new shared revision. The local Claude
placement addition was reconciled in the shared skill. The prior-work policy
already referenced by four native entry files was retained verbatim.

Original import paths describe the October layout. See the
[recovery notes](../README.md#local-archive-and-recovery) for relocated private
material. No private archive manifest or payload belongs in Git.
