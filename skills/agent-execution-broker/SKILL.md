---
name: agent-execution-broker
description: Use when discussing agent identity, sandboxing, uid/group tiers, `:exec` execution, `Adapter.Exec`, blast-radius classification, allow-lists as authorization, or why a static classifier should not be an authorization gate. Loads the two-layer agent execution model.
---

# Agent Execution Broker

Two layers, with a hard split in what each is for:

- **The harness** (Policy, allow-lists, blast-radius) catches *mistakes*.
- **The kernel** stops *attacks*.

Conflating these is the failure this design exists to prevent. A static
classifier is ranking metadata, not an authorization gate.

## Shape

One socket-activated broker daemon per group, running **as the tier it serves**
— so the security boundary is process identity, not a parameter check that
something inside the process could get wrong. BEAM proxies bytes over a unix
socket, because Erlang cannot receive file descriptors.

## What it demotes and relocates

- `blast_radius` becomes ranking metadata, **not** authorization.
- Timeout, output cap, and reaping move **out of** `Adapter.Exec` and **into**
  the broker.

Status: **not implemented.**

## Read the full spec

```text
../../memory/agent-execution-broker-spec.md
```

## Related

Shares its shape with the `credentials-broker` skill; the two meet at the
ambient-environment problem.

Resolve relative resource paths from this skill directory, not the process cwd.
