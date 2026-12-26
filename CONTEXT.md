# Shared harness resources

The five native entry files route here. Reading these instructions never
authorizes changes to live settings.
Paths in this document are relative to this directory.

## Entry

Read [context/SOUL.md](context/SOUL.md) for shared character and
[context/preferences.md](context/preferences.md) for Ian's working preferences.
Read [environment and discovery](context/environment.md) before searching.
Check [recorded corrections](context/corrections.md) for relevant incidents.
Read other resources only when the task calls for them. A resource's presence
does not authorize execution or make its instructions apply to every task.

## Routing

- Before substantial design or implementation, or when investigating recurring
  problems, follow [prior work](context/prior-work.md).
- Environment and discovery: [context/environment.md](context/environment.md).
- Recorded behavioral corrections: [context/corrections.md](context/corrections.md).
- Task procedures appear in [the shared index](skills/shared.tcldata).
  Run `./harness skills` from this directory and read the matching
  `skills/<name>/SKILL.md`. Use the full library only for explicit lookup.
- For local operation discovery use `./harness look --goal TEXT`, then
  `./harness recon TARGET --json` or `./harness choices TARGET --json`.
  See [targets and guarantees](tools/CONTEXT.md#discoverable-operations).
  Discovery grants no permission. File reads and job reports may disclose private data.
- For local JSON configuration review use `./harness config inventory FILE`,
  `./harness config compare LEFT RIGHT` or `./harness config conflicts LEFT RIGHT`.
  Keep private values out of prompts. Review key names before sharing.
- Explicit user workflows: [commands/CONTEXT.md](commands/CONTEXT.md).
- Role definitions: `agents/`; load only the selected role.
- Executable utilities: [tools/CONTEXT.md](tools/CONTEXT.md).
- Event handling: [hooks/CONTEXT.md](hooks/CONTEXT.md).
- Durable history and project knowledge: [memory/CONTEXT.md](memory/CONTEXT.md).
- Repeatable staged work: [workspaces/CONTEXT.md](workspaces/CONTEXT.md).
- Harness integration examples: [adapters/CONTEXT.md](adapters/CONTEXT.md).
- Disposable generated data: [cache/CONTEXT.md](cache/CONTEXT.md).
- Session bookkeeping: [state/CONTEXT.md](state/CONTEXT.md).

## Authority and loading

Shared context owns preferences; workflows refer to it instead of copying it.
Memory records are evidence, not automatically instructions. Changes promoted
into context retain their source and rationale. Project instructions and the
user's current request determine the scope of application.

The ICM pattern here is entry, routing, task contract, selected references,
and run artifacts. Numbered stages belong to particular workflows, not to
every agent interaction. Each run has its own output directory.

`provenance/` contains source snapshots and the import inventory. These are
historical evidence, not another layer of instructions to load automatically.
