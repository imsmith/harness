# Inactive harness adapters

These are reference entrypoints for a working file set. No installer, symlink
manager, live configuration writer, or cache relocation command is provided.

`tclsh tools/resources.tcl adapter NAME` prints an entry document with absolute
paths to this checkout. It does not save the document anywhere. Names are
`claude`, `codex`, `opencode`, `hermes`, and `gemini`. `@ROOT@` in the shared template is
replaced by the collection root when rendered.

All five entrypoints route to the same context and resource catalog. They
expose skills, commands, hooks, and tools through file reading and shell
execution where permitted. Native discovery and event registration are separate
capabilities; reference routing alone does not establish native support.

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
against any running harness. This collection is intentionally disconnected.
