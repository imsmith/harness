# Shared entry adapters

Each adapter maps a native Markdown path to one [entry template](entry.md).
The managed section points to the same context, shared procedures and CLI.
The native files remain the authority for host-specific permissions and
behavior. A pre-existing rule can still conflict with shared guidance.
Report such conflicts before changing either rule.

## Preview and synchronization

Run `./harness preview HOST` to see the managed section. The host names
are `claude`, `codex`, `opencode`, `hermes` and `gemini`.
Use `./harness diff` to inspect pending changes, then `./harness sync`
for a dry run. The CLI uses the default paths listed in the [README](../README.md).
Check for alternate profiles and environment overrides separately.

`./harness sync --apply` preflights all five existing entry files.
It rejects missing entries, final symlinks, multiple hard links and
ambiguous block markers. Parent directory links are supported. Put
native edits outside the markers. The entire managed section is replaced
on sync. No other settings, plugins, caches or credentials are installed.

## Restore

Changed entries have before and after copies under a private, Git-ignored
`state/backups/BATCH/` directory. The update uses a temporary file in
each destination directory, preserves permission bits and checks for
concurrent edits. Each rename is atomic. The batch is not a filesystem
transaction. Pause other writers while syncing.

Preview with `./harness restore BATCH`. Apply with
`./harness restore BATCH --apply`. Restore skips unchanged originals,
refuses later edits and saves a new backup of the replaced versions.
Keep these local backups private. They share the disk with the originals.

## Native boundaries

- Claude: CLAUDE.md, skills, commands, and JSON hook configuration have distinct
  native loading conventions. The files in `provenance/claude/`
  are historical reference material, not activated configuration.
- Codex: AGENTS.md supplies instructions. Shared skills can later be exposed
  through supported skill discovery locations; native command or hook behavior
  must not be inferred from Claude-compatible filenames.
- OpenCode: AGENTS.md supplies instructions; skills and Markdown commands have
  native discovery locations. Lifecycle plugins need event translation.
- Gemini: the example routes from GEMINI.md and assumes no plugin integration.
- Hermes: SOUL.md supplies character and routing; skills can be made available
  through supported skill directories. Native memory writes are not redirected
  by an instruction document. Use the shared record operation explicitly.

Native tools, permissions, credentials, provider/model configuration, and native
memory stores remain owned by their harness until a separate integration task.

## References consulted

- [ICM](https://github.com/RinDig/Interpretable-Context-Methodology): layered
  context, canonical sources, explicit stage contracts, editable outputs.
- [Codex instructions](https://learn.chatgpt.com/docs/agent-configuration/agents-md).
- [OpenCode skills](https://opencode.ai/docs/skills/) and
  [instructions](https://opencode.ai/docs/rules/).
- [Hermes skills](https://hermes-agent.nousresearch.com/docs/user-guide/features/skills).

References describe native conventions, not a claim of end-to-end validation
against any running harness. See the README for the local loading checks.
