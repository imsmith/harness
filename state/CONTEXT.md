# Session state

`sessions/<producer>/<encoded-session-id>.tcldata` holds start timestamps and
working directories. This is operational bookkeeping, not memory or cache.
The shared session utility preserves the first start and ignores compaction.

State is local and Git-ignored. Native harness databases remain in their source
working set; this collection does not open, move, merge, or reinterpret them.

`jobs/ID/ledger.json` contains a local audit mission and its checkpoint.
`report.txt` contains the corresponding private report. Use
`./harness job results ID` to check the evidence before reading it.
