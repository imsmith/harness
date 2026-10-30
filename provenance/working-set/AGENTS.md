<!-- CODEGRAPH_START -->
## CodeGraph

In repositories indexed by CodeGraph (a `.codegraph/` directory exists at the repo root), reach for it BEFORE grep/find or reading files when you need to understand or locate code:

- **MCP tool** (when available): `codegraph_explore` answers most code questions in one call — the relevant symbols' verbatim source plus the call paths between them, including dynamic-dispatch hops grep can't follow. Name a file or symbol in the query to read its current line-numbered source. If it's listed but deferred, load it by name via tool search.
- **Shell** (always works): `codegraph explore "<symbol names or question>"` prints the same output.

If there is no `.codegraph/` directory, skip CodeGraph entirely — indexing is the user's decision.
<!-- CODEGRAPH_END -->

<!-- STARS_START -->
## GitHub Stars

The user's ~3,500 starred GitHub repositories are published locally and refreshed automatically. They are a record of past discovery and evidence of taste.

- **Before recommending, adding, or web-searching for a library, tool, or reference implementation**, grep `~/Public/stars/catalog.edn` (one EDN map per line: `:repo :lang :stars :starred :pushed :archived :license :topics :desc`). Prefer a starred project over an unknown equivalent and say it came from the stars. A star is interest, not endorsement: check `:archived` and `:pushed`.
- **When a design choice is otherwise open**, read `~/Public/stars/TASTE.md` and use it as a prior. It never overrides an explicit instruction.
<!-- STARS_END -->

<!-- STANDARDS_START -->
## Standards corpus

A local corpus of every IETF RFC plus ~100 other specs lives at
`/home/imsmith/github/standards`. Read its `AGENTS.md` before any web lookup for a spec, RFC,
protocol, or data format. Quick form:
`cd /home/imsmith/github/standards && tclsh tools/find.tcl <terms>`.
<!-- STANDARDS_END -->
