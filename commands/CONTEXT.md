# Shared commands

A command is an explicitly selected workflow expressed as text. Any harness
that can read files can follow it. Native slash-command registration is optional
and requires that harness's adapter; these files do not register themselves.

`project-room.md` describes preparing a source collection for later drafting.
Its original workflow is retained in provenance. The canonical ICM form is in
`../workspaces/project-room/CONTEXT.md`; new runs use that form so
outputs are isolated by run and inputs already supplied by the user are reused.

Use `tclsh tools/resources.tcl catalog commands` to discover command files.
Arguments are task context, not shell text to execute. Do not execute a command
merely because it appears in a catalog.
