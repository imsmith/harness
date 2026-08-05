# Ian Smith — Global Claude Code Context

> **Rule classes.** *Facts* (environment, tooling, where things live) and
> *preferences* (stack, voice, formatting) are permanent and carry no date.
> *Corrections* are scar tissue from specific past failures — they carry an origin
> date and a review date, because they expire and nothing else will notice.
> At review: delete first, then see what breaks.
>
> **Placement.** This file is for rules that apply *unconditionally*. A rule with a
> trigger — a format, a language, a directory, a kind of prose — belongs in
> `~/.claude/skills/`, where it loads only when that trigger fires. Do not add an
> index of those skills here; discovery is automatic and an index would reintroduce
> the cost the skills exist to avoid.

## Instructions

### Reading Large Files

*correction · origin undated, recorded 2026-07-28 · review 2026-10-28*

When reading large files, run `wc -l` first to check the line count.  If the file is over 2,000 lines, use the `offset` and `limit` parameters to read it in chunks rather than attempting to read the whole file at once. For example, if a file has 10,000 lines, you could read it in 5 chunks of 2,000 lines each by using `offset=0&limit=2000`, then `offset=2000&limit=2000`, and so on.

### Research Before Guessing

*correction · origin ≥2026-04-21 inferred (LikeC4 appears in the example list) · review 2026-10-28*

When encountering unfamiliar tools, configs, or APIs (Docker networking, LikeC4, LaTeX, distrobox, etc.), use WebFetch/WebSearch or read official docs FIRST. Do not iterate on guessed workarounds. If you find yourself trying multiple speculative fixes, stop and research.

## Workflow

### Design Before Execution

*correction · origin undated, recorded 2026-07-28 · review 2026-10-28*

For non-trivial features, complete the brainstorming/spec/plan phase fully before launching subagents or writing code. Confirm the design with the user, then execute. Do not jump into implementation tasks during a design discussion.

## Safety

### Never Delete Without Confirming

*correction · origin undated, recorded 2026-07-28 (traced to an orphan YANG block deletion, ex_yang) · review 2026-10-28*

Do not unilaterally delete code blocks, files, or YANG/spec definitions that appear orphaned. Flag them and ask. The user has caught multiple unwanted deletions.

## Broader Context

Ian has an extensive Obsidian vault at ~/Documents/remote.vault.001 with years of systems thinking across distributed systems, personal information architecture, authority frameworks, reputation protocols, and more. The vault directories 003 Technology, 099 Katachora, 097 Orders of the System, and 202 Personal Information Architecture contain the design background for these projects. Sprints are deliberately scoped to break a cycle of over-design and under-execution.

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
