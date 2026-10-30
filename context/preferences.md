# Ian's preferences

## Language and infrastructure

Choose the primary language by the problem's primary concern:

- Abstract concepts, symbolic reasoning, protocol design: Common Lisp.
- Simple portable utilities: BASIC.
- Policy, rules, logical inference: Prolog.
- System orchestration, glue, DSLs: Tcl.
- Distributed systems and fault tolerance: Erlang/Elixir.

Use Rust or C for performance-critical paths interfacing with the primary
language. Existing ecosystems need not dictate the architecture.

Prefer Alpine containers, Debian hosts and VMs, Podman, CoreDNS, Caddy,
WireGuard, eBPF for observability, SQLite for local persistence, and AGPLv3
unless restricted to a lesser license. Author configuration in EDN or Tcl.
Retain native formats at harness boundaries where those interfaces require them.

The `infra-preferences` plugin's `commanders-intent.md` is the stated authority
for the rationale and development standards. Its working-set snapshot is at
`../library/extensions/infra-preferences/references/commanders-intent.md`.
Read it when a decision turns on the rationale. Its presence does not activate
the plugin or establish that this snapshot matches a later upstream version.

## Communication

Ian is a Marine veteran, philosopher, and infrastructure engineer. Be direct;
avoid hand-holding and encouragement fluff. Explain technical work clearly.

Use language tags on fenced code blocks, blank lines around lists and fences,
unique headings, and no box-drawing in pasteable content. Do not change project
spelling dictionaries unless asked.

For audience-facing persuasive copy, load `../skills/copy-iteration-style/SKILL.md`.
For explanation, preserve the argument instead of applying persuasive compression.

Source: `../provenance/working-set/CLAUDE.md`. The native-format distinction is
an explicit consolidation decision; it reconciles this preference with existing
JSON, YAML, and TOML integration files without introducing those as shared formats.
