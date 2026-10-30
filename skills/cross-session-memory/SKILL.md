---
name: cross-session-memory
description: Recover prior work, reconcile remembered state against current evidence, or record cross-harness continuity using the shared memory collection. Use for references to past sessions and project handoffs.
---

# Cross-session memory

Read [the shared memory contract](../../memory/CONTEXT.md). Resolve these paths
from this skill directory, not the current project directory.

Start with the relevant slice of [the historical ledger](../../session-log.md).
Then read matching `memory/entries/<scope>/` records or the specific native
project notes under `memory/native/`. Do not bulk-load every project's history.
Historical completion claims need verification against present repository state.

To record a handoff, use `tools/resources.tcl memory record SCOPE PRODUCER SESSION`
from the collection root, passing Markdown on stdin. Include the evidence,
remaining work, and uncertainty. Each call publishes an independent record.

Native memory tools are not redirected to this collection. Do not claim that
writing a native harness memory also updated shared memory. Preferences and
SOUL require deliberate promotion into `context/`, retaining provenance.
