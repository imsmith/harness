# Harness configuration: what is worth carrying forward

Historical first-pass assessment. The user subsequently clarified that the
goal is a disconnected shared working file set, using ICM as its template.
See `../README.md` and `../provenance/SOURCES.md` for the implemented scope,
which also includes resources absent from the original tracked checkout.

Assessment date: 2026-10-29. Scope: the 25 tracked files in this checkout.
The checked-in material is predominantly Claude Code configuration, with
portable working practices and project design notes mixed into it. Other
harness installations and referenced repositories were not audited. Assessments
below concern the contents of these files, not measured invocation frequency
or demonstrated effectiveness across models.

## The valuable core

### Verify the handoff, not just the implementation

The most distinctive operational lesson is that a faithful implementation can
preserve a defective plan. Exercise executable examples before handing them
off; derive fixtures from the real producer; test ordinary, actual-caller, and
adversarial input shapes; check the meaning and units of copied constants.
Prefer a tested repository artifact over a script transcribed into a plan.

Preserve the incident behind this lesson. Condense the repeated warnings and
rationalization table. Qualify the blanket demand to execute every command:
verification needs safe fixtures and environments, particularly for commands
that mutate infrastructure. This assessment did not validate the historical
incident's defect count independently.

Source: [verifying-specs-before-handoff](../skills/verifying-specs-before-handoff/SKILL.md).

### Separate conformance from house rules

Check standardized artifacts with suitable ecosystem tooling, then apply
project-specific constraints. A locally passing checker does not establish
interoperability. Preserve the concrete custom-validator incident.

Revise the claim that any disagreement proves the project validator wrong:
versions, dialects, configuration, and stricter project requirements must be
compared before assigning blame. Keep tool lists as maintained references,
not permanent authority claims.

Source: [upstream-spec-validation](../skills/upstream-spec-validation/SKILL.md).

### Manage instructions as maintained knowledge

Separate environment facts, personal preferences, and corrections grounded in
specific incidents. Keep unconditional guidance short; load conditional guidance
when the task calls for it. Record why a correction exists and when to review it.

Revise two absolutes: environment facts can become stale, and a review date
should not automatically remove a protection against destructive behavior.
Use deliberate trials for behavioral corrections and retain their provenance.

Sources: [global context](../CLAUDE.md),
[rule-class procedure](../skills/claude-md-rule-classes/SKILL.md),
[historical rationale](claude-md-rule-classes.md).

### Preserve Ian's specific preferences

Keep language selection by primary concern, the infrastructure and persistence
preferences, direct communication, and pasteable Markdown. Preserve the
distinction between persuasive writing and technical explanation. Named actors
and concrete mechanisms are more useful guidance than generic instructions to
write clearly.

The stack summary names an external authoritative source. Preserve that
authority relationship rather than letting multiple harness copies drift.
Clarify the scope of the JSON/YAML prohibition: the repository itself contains
tool-owned JSON settings and skill metadata. A preference for authored formats
needs to distinguish those from formats an integration requires.

Sources: [global context](../CLAUDE.md),
[copy procedure](../skills/copy-iteration-style/SKILL.md),
[copy examples and rationale](copy-iteration-style.md).

### Recover context cheaply, then verify current state

Keep a short session ledger for discovery and project-specific bookmarks for
resuming work. Read the relevant slice instead of loading every project's
history. Treat historical completion statements as leads, not proof of the
current repository state.

Sources: [cross-session-memory](../skills/cross-session-memory/SKILL.md),
[session ledger](../session-log.md).

### Preserve authority boundaries as design knowledge

The execution and credentials broker proposals contain substantial original
design work: separate intent checks from system enforcement, put process
lifecycle controls with the process owner, scope delegated authority, and join
agent identity to operational audit records.

Keep both full proposals with their explicit unimplemented status. They are
project architecture, not universal harness instructions or verified security
guarantees. Implementation details and feasibility claims need validation in
their owning projects before execution.

Sources: [execution broker](agent-execution-broker-spec.md),
[credentials broker](credentials-broker-spec.md).

## What to do with the existing material

- **CLAUDE.md:** extract the portable preferences and instruction-maintenance
  convention. Leave Claude-specific discovery and tool references in its adapter.
  Four corrections have a 2026-10-28 review date; review them explicitly.
- **Verification skills:** retain the handoff and conformance procedures, with
  the qualifications above. The handoff correction is due 2026-11-05; the
  conformance correction was due 2026-10-28. Dates are review signals, not proof
  that the lessons are obsolete.
- **toolchain-isolation:** retain the preference for the project's own build
  environment and avoiding host contamination. Separate that intent from the
  specific distrobox recipe and language exceptions. Its review was also due
  2026-10-28.
- **Rule-class and copy skill/memory pairs:** retain short procedures plus
  distinct incident examples. Remove repeated normative wording during a later
  migration, keeping one authoritative statement of each rule.
- **Broker skill/spec pairs:** preserve the specs as project knowledge. The
  skills are retrieval pointers; their broad credential and execution triggers
  should not make an unimplemented personal design govern unrelated work.
- **cross-session-memory and session-log.md:** retain the retrieval method and
  historical ledger. Put harness-specific path conventions in adapters.
- **internal-researcher and research-curator:** condense into task procedures
  with source provenance, contradiction handling, intellectual connections,
  publication state, and concrete outputs. The expertise claims, motivational
  prose, and rigid output counts add little. Whole-corpus reading should be an
  explicit task choice, not the default for every research request.
- **resource-librarian:** retain inventory-before-reorganization and dependency
  checks. Much of the rest is generic file-management advice already expressed
  more concretely in project-room.
- **yang-data-modeler:** retain domain invariants, cardinality, temporal
  modeling, and the conceptual/logical/physical distinction. Put YANG validation
  in a specialized procedure; verify dated standards claims when using it.
- **project-room:** retain the inventory, source authority, duplicate/conflict
  records, and working brief. Scale the seven-folder workflow to the material.
  Four mandatory sequential questions should become questions for missing
  information; copying every original should be justified by the task.
- **hooks/codegraph-prompt-hook.sh and its test:** retain together as a
  documented workaround with a retirement condition. The test depends on Ian's
  local repository and mounts and creates directories there; it is not a
  portable regression suite. Upstream fix status was not checked here.
- **hooks/session-start-stamp.sh:** keep with the session-wrap integration.
  Its cwd-based key distinguishes projects, but concurrent sessions in the same
  directory overwrite the same timestamp.
- **settings.json and statusline-command.sh:** retain as Claude integration
  material. Model selection, plugin switches, local paths, and presentation
  settings do not belong in the portable behavioral core.
- **.gitignore:** retain the distinction between authored configuration and
  generated state. Its deny-by-default policy is useful for a live harness
  directory, but every new tracked documentation location needs an exception.

## Drift and missing dependencies

The rule-class memory still says this directory is not a Git repository and
that initialization is pending. This checkout and its history contradict that
historical status. Preserve the original context as history rather than present
environment guidance.

The checked-in ledger ends on 2026-08-05. It cannot establish activity or project
status after that date.

The configuration references material outside this checkout: infra-preferences
and its commanders-intent.md, session-wrap and /wrap, literate-programming,
project bookmarks, plugin marketplaces, the Obsidian vault, and local CodeGraph
installation/reproduction files. Settings record intended enablement, not proof
that those integrations are available. A cross-harness migration needs a small
dependency inventory before copying behavior.

The generic agents' model names and frontmatter, absolute ~/.claude paths,
hook event names, and tool-specific read instructions are adapter details.
Copying them wholesale would carry assumptions along with the useful ideas.

## Proposed destination and first migration

Use a small shared source for personal preferences, separate task procedures
for conditional behavior, project-owned design notes, and a historical ledger.
Give each harness a thin adapter for loading these sources and configuring its
tools. Avoid building a configuration generator before the shared content and
actual adapter differences are understood.

First, agree on the portable core above and resolve the expired corrections.
Then consolidate the duplicated rule and copy guidance, preserve the broker
notes with project ownership, and shorten the generic agent definitions into
procedures with explicit inputs and outputs. Migrate one harness at a time,
checking retrieval paths and hooks before retiring old copies.

This document is an assessment and proposed migration. No source configuration
was moved, removed, or activated by producing it.
