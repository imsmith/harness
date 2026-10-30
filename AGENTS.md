# Working on this collection

Read [CONTEXT.md](CONTEXT.md) for shared resource routing.

This is an offline working file set. Do not install it, create links into live
harness directories, modify live configuration, or relocate external caches
unless the user separately requests that work.

Keep canonical authored resources in this repository. Preserve source
provenance when importing material; keep conflicting variants distinguishable.
Do not import credentials, environment secrets, session databases, or caches
into version control. Adapter examples are inactive documents, not installers.

Use Tcl for the local resource utilities. Run `tclsh tests/resources.test`
after changes to those utilities. Tests must write only into temporary fixtures.

Before code discovery in an indexed repository, use CodeGraph. Before choosing
external libraries or tools, consult `~/Public/stars/catalog.edn`; use
`~/Public/stars/TASTE.md` when a design choice is open. Before looking up a
standard, read `/home/imsmith/github/standards/AGENTS.md` and consult that corpus.
