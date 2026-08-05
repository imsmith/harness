---
name: System-layer credentials broker (Comn.Secrets adapter surface)
description: Design spec for a single host-side credentials broker that wraps Comn.Secrets and exposes it to non-Elixir tools (AWS, GCP, Azure, ssh, gpg, OAuth) via their native protocols. Cliff is the first major consumer; this spec defines the broker, not cliff.
type: project
date: 2026-04-28
status: spec / not yet implemented
---

# System-layer credentials broker

## Why this exists

Logging into anything is the dumbest form of punishment. Each cloud and tool has its own credential dance: `aws-vault` for AWS, `gcloud auth` for GCP, `az login` for Azure, `ssh-agent` for SSH, `gpg-agent` for signing, `~/.npmrc` tokens, `~/.docker/config.json`, on and on. Every one of them holds a partial answer to the same question — *who is acting under what authority right now* — and none of them compose. The result is N separate vaults, each with its own unlock UX, its own lifecycle, its own attack surface, and its own audit story.

This spec defines a single host-side credentials broker that holds the user's real authority (root credentials, refresh tokens, hardware-backed identities) and serves scoped, ephemeral credentials to consuming tools through *their own native protocols*. The broker is the only thing that ever sees root material. Everything else sees an endpoint.

## Architectural commitments

1. **One vault, not many.** A single long-running daemon on the host. If you only run one vault, this is the one.
2. **Crypto is commodity.** Sealing-at-rest via OS keychain (libsecret/Keychain/KWallet); hardware-backed via TPM/Secure Enclave/YubiKey when available. Don't write new crypto; consume `Comn.Secrets` and existing OS primitives.
3. **The architecture lives in the integration surface.** The broker's value is its **adapter** layer: small protocol-translating shims that speak each downstream tool's native language without that tool knowing the broker exists. Adapter count is the surface area; new adapters are how the system grows.
4. **Policy lives in the consumer's profile.** The broker enforces what its API grants; the consumer (cliff session, agent process, etc.) declares what it intends to request, and the broker checks it against its own policy. Asymmetric: the broker is the trusted enforcement point; the consumer's profile is the *intent declaration*.
5. **Capability-passing, not secret-passing.** The broker hands out endpoints/tokens, not files-with-secrets. Consumers exercise capabilities; they never copy them.

## Relationship to existing work

- **`Comn.Secrets`** (in the `Comn.*` runtime substrate) is the kernel: lock/unlock, encode, sign, identity binding. Already designed and in use Elixir-side. The broker IS Comn.Secrets, with the addition of a system-layer process boundary and adapter sockets so non-Elixir tools can consume it.
- **`Comn.Identity`** resolves who is asking; the broker uses it to authenticate consumer requests.
- **`Comn.Events`** carries audit trail of every credential issuance/use.
- **`Comn.Contexts`** carries the request/session/agent identity through the broker's API.
- **`cliff`** is the first major non-Elixir consumer: cliff sandboxes mount adapter sockets and run unmodified vendor tools (aws CLI, gcloud, ssh, gpg) that talk to the adapters as if they were the real services.
- **Vault prior art** (`Using ssh-agent for program authorization.md`, `Vaults Crypts and Secrets.md`, `MRD for Comn framework.md`): the capability-passing model is already articulated; SPIFFE/SPIRE is the closest industrial precedent; HashiCorp Vault has the right architecture but the wrong lifecycle (server-room product, not desktop daemon) and the wrong adapter shape (doesn't speak `SSH_AUTH_SOCK`/IMDS/metadata-server natively).
- **Katachora vocabulary**: the broker is an **authority** holding warrants; an adapter is a **scope of office** through which that authority is exercised in a specific protocol; the consumer is an **agent acting under warrant** with revocable, time-bounded delegation.

## Components

### 1. Broker daemon

Long-running host-side process. Single point of unlock. Responsibilities:

- Hold root credentials (encrypted at rest via OS keychain, optionally hardware-sealed).
- Mint short-lived scoped credentials on request.
- Authenticate consumers (process namespace, session token from cliff, mTLS, whatever — pluggable).
- Enforce policy (what may be requested by whom for which adapter).
- Emit `Comn.Events` for every issuance and use.
- Manage adapter lifecycles (spawn/respawn/health-check).

Lifecycle: starts at user login (systemd user unit on Linux, launchd on macOS). Runs until logout. Unlock UX is per-session (passphrase, hardware tap) not per-request — same shape as `ssh-agent` after `ssh-add`.

### 2. Adapters

Small protocol-translating shims, one per downstream tool. Each adapter:

- Is a small Tcl/Elixir/Go/Rust program — language is per-adapter, no monoculture required.
- Listens on a unix socket (preferred) or local TCP endpoint.
- Speaks one native protocol fluently. The downstream tool *cannot tell* it isn't talking to the real service.
- Forwards requests to the broker over the broker's internal API.
- Is independently testable, swappable, and versioned.

Initial adapter set (in rough priority order for what we'd actually use):

| Adapter | Protocol | Downstream tools |
|---|---|---|
| `aws-imds` | EC2 IMDSv2 over HTTP at `169.254.169.254` (or `AWS_CONTAINER_CREDENTIALS_FULL_URI`) | aws CLI, AWS SDKs in any language |
| `ssh-agent` | OpenSSH agent socket protocol over `$SSH_AUTH_SOCK` | ssh, scp, rsync, git over ssh |
| `gpg-agent` | gpg-agent socket protocol | gpg, git signing |
| `gcp-metadata` | GCE metadata server over HTTP at `metadata.google.internal` | gcloud, GCP SDKs |
| `azure-imds` | Azure IMDS managed-identity emulation | az, Azure SDKs |
| `oauth2-helper` | OAuth2 token endpoint shim (file or HTTP) | npm/cargo/maven/pip registry auth, GitHub |
| `git-credential` | git-credential helper protocol | git remote auth (HTTPS) |
| `docker-config` | docker `~/.docker/config.json` credential helper protocol | docker, podman, kubectl image pulls |
| `kubeconfig-exec` | kubectl `exec` credential plugin protocol | kubectl |
| `mtls-cert` | x.509 cert + key issuance for service-to-service | curl, custom services |

Each adapter is small (low hundreds of LOC at most). Adding a new one is an afternoon, not a project.

### 3. Consumer interface

Two consumption modes:

**Direct (process is on the host):** consumer sets the relevant env var (`SSH_AUTH_SOCK`, `AWS_CONTAINER_CREDENTIALS_FULL_URI`, etc.) to point at the adapter's socket. Tool works unmodified.

**Sandboxed (process is in cliff or similar):** the orchestrator (cliff) bind-mounts the adapter's socket into the sandbox at the conventional path, sets the env var inside the sandbox, and the sandbox's tools see what looks like a normal cloud/agent endpoint. The cliff *profile* declares which adapters and scopes the sandbox may use; cliff enforces the mount/env-var setup; the broker enforces the underlying policy.

### 4. Policy model

Policy expressed in `Comn.*`-native form (edn or Elixir terms — *not* JSON, *not* HCL). Broadly:

```edn
{:consumer cliff/dev-aws-vault
 :allow {aws-imds {:account "123456789" :scopes [waf ec2 elb cloudwatch ssm-read]}
         ssh-agent {:keys ["github" "production-bastion"]}}
 :ttl-max 3600
 :require-confirm-on [aws-imds]}
```

Decisions:
- Per-consumer (cliff session, host process tree, etc.).
- Adapter-scoped (you can't request what isn't enumerated).
- TTL-bounded (broker refuses long sessions).
- Optional per-request human confirmation (the `ssh-add -c` model).

## Threat model

- **Broker compromise** = total compromise. Hardware-backed sealing is strongly recommended, not optional past prototype stage.
- **Adapter compromise** = scoped compromise. An adapter only knows about its protocol and only forwards requests to the broker; the broker enforces what may be issued.
- **Consumer compromise** = scoped to what the consumer's policy allowed it to request. Profile authorship matters.
- **Audit recovery** = `Comn.Events` log of every issuance; given a leaked credential, you can identify which consumer was issued it, when, and against what policy.

## Open questions

- **Unlock UX.** Per-boot passphrase + libsecret? Hardware-tap per scope-grant? Sliding TTL with re-prompt? Probably configurable per-adapter.
- **Authentication of consumers to the broker.** Process-namespace identity is fragile; mTLS with cliff-minted client certs is heavier but more sound. Worth its own subspec.
- **Multi-account / multi-tenant.** A single broker serving multiple AWS accounts, multiple GCP projects, multiple SSH identities. The policy model handles it; the unlock UX and the audit ergonomics need design.
- **Cross-machine federation.** When you `cliff run` on a remote host (someday), does the local broker forward, the way `ssh -A` forwards `SSH_AUTH_SOCK`? Probably yes, with the same hard caveat: forwarded authority is full authority within scope, including to a hostile host.
- **Bootstrap.** First-time setup of a new identity (e.g., enrolling a new AWS account, adding a new SSH key) — does the broker have its own admin CLI, or does it lean on the underlying tools?
- **Naming.** Probably not "broker." Probably part of the `Comn.*` family or close to it. Naming is the user's call, not mine.

## Non-goals

- Replacing the cloud providers' own server-side IAM systems. The broker is the *client-side* convenience and security layer. The actual permissions still live in AWS IAM / GCP IAM / Azure RBAC.
- Becoming a secrets-management system for application-level secrets (database passwords, API keys for SaaS). That's `Comn.Secrets` proper. The broker is specifically about *authentication-to-other-systems* credentials.
- Becoming a CI/CD secrets system. Different threat model, different lifecycle.
- Becoming a server. Desktop daemon only. Multi-user / shared-host scenarios are out of scope.

## Implementation sequencing (when work begins)

1. **Adapter contract spec.** What does an adapter look like, what does it consume from the broker, what does it expose? One short doc, maybe 50 lines.
2. **Broker minimal core.** Comn.Secrets + a single API socket + one adapter (`ssh-agent`, because the protocol is simple and the win is immediate — replaces existing ssh-agent, adds policy + audit).
3. **`aws-imds` adapter.** First cloud adapter. Replaces `aws-vault`. Validates the model on a real downstream consumer (cliff sandboxes for avx-waf-test).
4. **cliff integration spec.** `cliff` profiles grow a `creds-broker { ... }` block declaring adapter mounts and scope requests. Replaces the current `creds { helper=... }` pattern for anything not snapshot-mode.
5. **Remaining adapters as needed.** Each is small; add when a real use case appears, not speculatively.

## Why the snapshot helpers we just shipped don't change

`helpers/aws-vault.tcl` and `profiles/dev-aws-vault.tcl` (cliff, 2026-04-28) remain useful: snapshot mode with frozen, expiring creds is the **circuit breaker** pattern for sandbox/yolo work — see `feedback_expiring_creds`. That's a different design point from the broker, and both should coexist:

- **Snapshot mode** for short, exploratory, "I'm about to do something potentially dumb" sandboxes. Creds expire mid-session intentionally.
- **Broker mode** for long-running work where transparent rotation matters and the goal is "credentials should be invisible infrastructure."

The broker doesn't deprecate the snapshot helper; it provides the alternative end of a spectrum.
