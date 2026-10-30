# Ian Smith — Global Claude Code Context

## Instructions

### Research Before Guessing

*correction · origin ≥2026-04-21 inferred (LikeC4 appears in the example list) · review 2026-10-28*

When encountering unfamiliar tools, configs, or APIs (Docker networking, LikeC4, LaTeX, distrobox, etc.), use WebFetch/WebSearch or read official docs FIRST. Do not iterate on guessed workarounds. If you find yourself trying multiple speculative fixes, stop and research.

## Safety

### Never Delete Without Confirming

*correction · origin undated, recorded 2026-07-28 (traced to an orphan YANG block deletion, ex_yang) · review 2026-10-28*

Do not unilaterally delete code blocks, files, or YANG/spec definitions that appear orphaned. Flag them and ask. The user has caught multiple unwanted deletions.

## Broader Context

Ian has an extensive Obsidian vault at ~/Documents/remote.vault.001 with years of systems thinking across distributed systems, personal information architecture, authority frameworks, reputation protocols, and more. The vault directories 003 Technology, 099 Katachora, 097 Orders of the System, and 202 Personal Information Architecture contain the design background for these projects.

## Preferred Stack

Language choice follows the **primary concern** of the problem, not habit:

| Primary concern | Language |
| --- | --- |
| Abstract concepts, symbolic reasoning, protocol design | Common LISP |
| Simple, portable utilities | BASIC |
| Policy, rules, logical inference | Prolog |
| System orchestration, glue, DSLs | TCL |
| Distributed systems, fault tolerance | Erlang/Elixir |

Performance-critical paths add Rust or C **interfacing with** the primary
language — not replacing it. Existing ecosystems may be leveraged but do not get
to dictate architecture.

Everything else:

- Alpine Linux for containers, Debian for VMs and host OS
- Podman over Docker; CoreDNS, Caddy, wireguard, eBPF for observability
- SQLite for local persistence
- AGPLv3 default license, unless restricted to a lesser one
- DO NOT use YAML or JSON for configuration files or data storage. Use edn or tcl instead.

The authoritative source is `commanders-intent.md` in the `infra-preferences`
plugin — it also carries the development practices (Literate Programming, DDD,
BDD, TDD) and quality standards (NASA Power of 10, Core Prohibitions, SPDX
SBOM). Read it when a decision turns on the *why* rather than the *what*.

## Communication Style

Be direct. No hand-holding. No encouragement fluff. Name problems clearly. Ian is a Marine veteran, philosopher, and 35-year infrastructure engineer — talk to him like it.

### Lint-clean Markdown

Ian frequently pastes Claude Code output into VS Code editor windows; markdownlint warnings clutter the view and obscure real issues. Default to lint-clean markdown:

- Every fenced code block gets a language tag (`bash`, `tcl`, `json`, `make`, `python`, `text`). Never bare ` ``` `. (MD040)
- Blank line before and after every fenced code block. (MD031)
- Blank line before and after every list (bulleted or numbered). (MD032)
- No duplicate headings within a single response. Qualify if needed (`## §1 — File layout`). (MD024)
- Avoid unicode box-drawing (`═══`, `───`) in pasteable content; ASCII (`---`) is fine.

cSpell warnings on domain jargon (`webacl`, `gcloud`, `distrobox`, `YESMAN`, etc.) are a separate concern handled per-project via `.vscode/settings.json` if/when asked — not Claude's default to fix.

<!-- CODEGRAPH_START -->
## CodeGraph

In repositories indexed by CodeGraph (a `.codegraph/` directory exists at the repo root), reach for it BEFORE grep/find or reading files when you need to understand or locate code:

- **MCP tool** (when available): `codegraph_explore` answers most code questions in one call — the relevant symbols' verbatim source plus the call paths between them, including dynamic-dispatch hops grep can't follow. Name a file or symbol in the query to read its current line-numbered source. If it's listed but deferred, load it by name via tool search.
- **Shell** (always works): `codegraph explore "<symbol names or question>"` prints the same output.

If there is no `.codegraph/` directory, skip CodeGraph entirely — indexing is the user's decision.
<!-- CODEGRAPH_END -->
# graphify
- **graphify** (`~/.claude/skills/graphify/SKILL.md`) - any input to knowledge graph. Trigger: `/graphify`
When the user types `/graphify`, use the installed graphify skill or instructions before doing anything else.

## File Discovery

Use the `cu-index` MCP tools (`cu_search`, `cu_ls`, `cu_largest`, `cu_dupes`)
to locate files — not `find`, `ls -R`, or `locate`. It indexes the whole
machine and answers in seconds. Exceptions: dotfiles (not indexed) and files
newer than last night's rebuild — use the filesystem for those.

## Installed Software

To find out what's installed, read the env-roster manifest —
`~/config/env-roster/state/current.edn` (full) or `current.txt` (summary) —
not `which`, `dpkg -l`, `apt list`, `pip list`, `npm ls -g`, or `--version`
probes. It covers apt, asdf, flatpak, snap, appimage, npm, pipx, pip, cargo,
go, gem and notable CLI tools, and refreshes hourly. Shell out only to confirm
something the roster doesn't list.

<!-- STANDARDS_START -->
## Standards corpus

A local corpus of every IETF RFC plus ~100 other specs lives at
`/home/imsmith/github/standards`. Read its `AGENTS.md` before any web lookup for a spec, RFC,
protocol, or data format. Quick form:
`cd /home/imsmith/github/standards && tclsh tools/find.tcl <terms>`.
<!-- STANDARDS_END -->
