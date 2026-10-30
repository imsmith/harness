# Environment and discovery

These are location facts from the working set, not prerequisites installed by
this repository. Check availability before depending on them.

- In repositories with a `.codegraph/` index, use `codegraph_explore` or
  `codegraph explore` before textual code discovery. Do not create an index
  merely to use this collection.
- Search `~/Public/stars/catalog.edn` before recommending or searching for
  external libraries, tools, or reference implementations. Consult
  `~/Public/stars/TASTE.md` when design choices are open. Check archive status
  and recency; a star records interest, not endorsement.
- Before external standards lookup, read
  `/home/imsmith/github/standards/AGENTS.md` and search the local corpus.
- When available, `cu-index` tools locate machine-wide files. Dotfiles and files
  newer than the index may require direct filesystem inspection.
- Installed software is cataloged in `~/config/env-roster/state/current.edn`
  and `current.txt`; consult it before probing individual installations.
- Design background lives in `~/Documents/remote.vault.001`, especially
  `003 Technology`, `099 Katachora`, `097 Orders of the System`, and
  `202 Personal Information Architecture`. Load only relevant material.

Sources: `../provenance/working-set/AGENTS.md` and `CLAUDE.md`.
Paths describe the source machine. No adapter assumes they exist elsewhere.
