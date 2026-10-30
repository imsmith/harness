---
name: github-stars
description: Use before recommending, choosing, adding, or web-searching for a library, tool, dependency, protocol implementation, or reference design, and when a design choice is open and the user's taste should decide it. Searches the user's ~3,500 starred GitHub repositories (past discovery) and loads the taste profile derived from them.
---

# GitHub Stars

The user stars a repository when it is worth finding again. The stars are
published locally, refreshed daily by a systemd timer, as two files:

| File | Use |
| --- | --- |
| `~/Public/stars/catalog.edn` | Every public star, one EDN map per line. Grep it. |
| `~/Public/stars/TASTE.md` | Taste profile: languages, topics, what is arriving, what went quiet, recent stars. Read it. |

## Leveraging past discovery

Search the catalog **before** searching the web or proposing something from
general knowledge:

```bash
grep -i 'wireguard' ~/Public/stars/catalog.edn
grep -i ':lang "Elixir"' ~/Public/stars/catalog.edn | grep -i 'crdt'
```

Keys are `:repo :lang :stars :starred :pushed :archived :license :topics :desc`;
the URL is `https://github.com/` plus `:repo`. Try synonyms; topics are whatever
the upstream author typed.

- Prefer a starred project over an unknown equivalent, and say it came from the
  stars.
- A star is interest, not endorsement. Check `:archived` and `:pushed` before
  proposing one as a dependency.
- No match is information too: say the stars had nothing, then look elsewhere.

## Taste

Read `~/Public/stars/TASTE.md` when a choice is otherwise open. It is a prior,
never an override of an explicit instruction or of `CLAUDE.md`.

## Beyond grep

If the `stars` MCP server is loaded, its `find_stars` tool is the same search
with structured arguments; `stars find [--lang L] term...` is the shell form.
Counts, joins, change over time, and private stars live in SQLite at
`~/.local/state/stars/stars.db` (tables `repos`, `repo_topics`). Query recipes
are in `docs/queries.md` of `~/github/animated-giggle`.
