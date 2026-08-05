---
name: upstream-spec-validation
description: Use when authoring, validating, linting, or reviewing files in a standardized format — YANG, LikeC4, Gherkin, OpenAPI, JSON Schema, Protobuf, XSD — and especially when a project has its own validator, linter, or checker script for that format. Establishes which validator is authoritative.
---

# Validate Against Real Ecosystem Tools

*correction · origin 2026-04-21 (avx-ms-sentinel: "architect named custom-validator defect across spec stack") · review 2026-10-28*

## The rule

Validate against the **actual upstream tooling**, not a project's custom
validator.

A custom validator is for project-specific rules layered **on top of** upstream
conformance. It is never a substitute for it. A file that passes the local
checker and fails `pyang` is a broken file with a reassuring test suite.

## Order of operations

1. Run the upstream tool first. It defines conformance.
2. Run the project validator second, for house rules only.
3. If the two disagree, upstream wins and the project validator has a bug.

## Upstream tools by format

| Format | Authoritative tool |
| --- | --- |
| YANG | `pyang`, `yanglint` (libyang) |
| LikeC4 | `likec4 validate` / the official CLI |
| Gherkin | the real Cucumber/Behave parser |
| OpenAPI | `spectral`, `openapi-spec-validator` |
| JSON Schema | a spec-compliant validator for the declared draft |
| Protobuf | `protoc` |

If the upstream tool is not installed, install it — in a distrobox, per the
`toolchain-isolation` skill — rather than trusting the local substitute.

## Why this is a correction

An architect found a defect that had propagated across an entire spec stack
because a custom validator was treated as authoritative. At the 2026-10-28
review: delete it, then see what breaks.
