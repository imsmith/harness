---
name: credentials-broker
description: Use when discussing credentials, secrets handling, cliff `creds {}` blocks, multi-cloud auth, agent-mode credential access, ssh-agent/gpg-agent/aws-imds/gcp-metadata style adapters, or `Comn.Secrets` and `Comn.*` substrate work. Loads the host-side credentials broker design.
---

# Credentials Broker

The architectural answer to "I want ssh-agent, but for cloud credentials."

A single host-side broker wraps `Comn.Secrets`. Consuming tools do not learn a
new protocol — adapter shims (aws-imds, ssh-agent, gpg-agent, gcp-metadata, and
others) present each tool the credential interface it already speaks, and the
broker answers behind them.

Status: **not yet implemented.** `cliff` is the first major consumer.

## Read the full spec

The complete design lives at:

```text
../../memory/credentials-broker-spec.md
```

Read it before proposing any credential-handling mechanism, so a new design does
not get invented alongside this one.

## Related

Shares its shape with the agent execution broker — both meet at the
ambient-environment problem, where a process inherits authority from its
surroundings rather than being granted it explicitly. See the
`agent-execution-broker` skill.

Resolve relative resource paths from this skill directory, not the process cwd.
