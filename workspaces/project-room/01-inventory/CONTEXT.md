# Inventory sources

## Inputs

Read the parent workflow contract and the user-supplied source list. Consult
`../../../context/environment.md` only if machine-wide discovery is needed.
Do not traverse outside the supplied source scope.

## Process

Identify each source's path, type, date, owner when known, authority, relevance,
and intended use. Distinguish observed metadata from inferred status. Record
unreadable and missing sources. Do not move or rename source files.

## Outputs

Write `01-inventory/sources.md` under this run's output root. Include enough
provenance to reopen each source. Completion means every in-scope source is
accounted for, including exclusions with reasons.
