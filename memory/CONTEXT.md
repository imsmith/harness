# Shared memory

## Read

Start with `../session-log.md` for historical project discovery. It is a source
snapshot, not an assertion about current repository state. Then read the
specific note or project record relevant to the task.

- `agent-execution-broker-spec.md` and `credentials-broker-spec.md`: design
  proposals; preserve their unimplemented status until independently verified.
- `copy-iteration-style.md`: concrete examples behind the writing preference.
- `claude-md-rule-classes.md`: historical rationale; some environment claims
  describe the past and must not be treated as current facts.
- `entries/<scope>/`: new shared observations, decisions, and session summaries.
- `native/<producer>/`: reserved for future lossless native memory imports.
  A native database is durable state, never a disposable cache.

## Write

Use `tclsh tools/resources.tcl memory record SCOPE PRODUCER SESSION` from the
collection root, sending the record body on stdin. Name the project or `user`
as the scope. Include supporting evidence, uncertainty, and any superseded
record in the body. Each invocation publishes a separate file; do not rewrite
other sessions' records or append concurrently to a shared ledger.

Curated preferences and SOUL live in `../context/`. Promote a memory into them
only as an intentional, source-attributed change. Native harness memory tools
are not wired to this collection; adapter documents explain this limitation.

Private records stay outside version control by default. Deliberately curated
design notes already tracked here remain versioned.
