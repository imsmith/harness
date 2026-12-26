# From discoverable operations to running code

24 December 2026 · [Proposed operations](discoverable-operations.md) · Local source review and focused tests

**Local implementation, 25 December 2026.** The [operator guide](../tools/CONTEXT.md#discoverable-operations)
covers the runnable discovery subset. Start with `./harness look`, inspect
Comn with `./harness recon comn` and try `./harness choices README.md`.
Provider substitution is exercised on scoped file reads. Job inspection
covers the local audit worker. The remaining domain examples are design targets.

**The first reference contract is implemented.** LLMAgent `2feb3a4` adds two opt-in providers for [scoped files](../../../github/llmagent/docs/scoped-files.md). Comn already defines what a local implementation can tell a caller. LLMAgent already advertises, selects and invokes providers. Anemos already gives those providers names and verbs that rules can use. The weakest link is the description of each individual action and the evidence returned after it runs.

## What exists at each boundary

This review compares Comn `0df35e1` and LLMAgent `2feb3a4` against the original LLMAgent baseline `e7106be`. LLMAgent's [lockfile](../../../github/llmagent/mix.lock) and its installed dependency both select Comn `c702fd1`. The intervening library changes affect discovery, events, supervision and the newer telemetry module. Do not assume that the latest Comn telemetry integration ships in this LLMAgent build.

| Responsibility | Existing implementation | What remains |
| --- | --- | --- |
| Describe a local implementation | [Comn](../../../github/comn/lib/comn/comn.ex) supplies look, recon, choices and act. [Discovery](../../../github/comn/lib/comn/discovery.ex) indexes by module, type and behaviour. | Select which local capabilities merit external exposure. An implementation being discoverable locally says nothing about who should invoke it. |
| Substitute a backend | [Comn.Repo](../../../github/comn/lib/comn/repo.ex) has describe, get, set, delete and observe, a common handle and lifecycle, and nine shapes with additional verbs. | Apply the same design discipline to other domains. Keep domain-specific effects such as sending mail explicit. |
| Advertise an offering | [ToolAd](../../../github/llmagent/lib/llmagent/tool_ad.ex) separates operational, constraint and affordance data, with fidelity, provenance and lease. | Fill in each action's Kind, input and result contract, effects, preconditions and success criteria. Version the contract independently of a provider. |
| Find a provider | [Discovery](../../../github/llmagent/lib/llmagent/tools/discovery.ex) filters coordinates, Kinds and fidelity, ranks by fidelity, confidence and recency, and manages subscriptions and leases. | [ToolQuery](../../../github/llmagent/lib/llmagent/tool_query.ex) now matches an advertised action plus exact top-level constraint and provenance values. Range comparisons and inferred guarantees remain outside that contract. |
| Present verbs to rules | [Anemos](../../../github/llmagent/lib/llmagent/anemos.ex) lists verbs, projects ads into look, recon and choices, and invokes through Dispatcher with a policy. It propagates Comn context into the isolated call. | Its inventory is a view of registered offers. Add a separate view of what this caller can do on this target. Anemos honors a declared action Kind and otherwise tries query, compute, generate and action. |
| Invoke and authorize | [Dispatcher](../../../github/llmagent/lib/llmagent/tool/dispatcher.ex) accepts a coordinate or an Ad, evaluates [Policy](../../../github/llmagent/lib/llmagent/tool/policy.ex), handles approvals, checks Kind and binding, invokes and emits telemetry. | Policy sees the Ad, Kind and action. Add checks against the resolved resource and requested effect. Scoped file calls revalidate registration after approval and check the revision before replacement. Other providers need their own target checks. |
| Adapt implementations | [Kinds](../../../github/llmagent/lib/llmagent/tool/kinds.ex) defines seven calling conventions. [Bindings](../../../github/llmagent/lib/llmagent/tool/bindings.ex) seeds module, exec, OpenAI chat and scoped file bindings. | Another implementation of an existing calling convention usually needs a provider or binding. A new resource noun alone requires no new Kind. |
| Preserve evidence | [Events](../../../github/llmagent/lib/llmagent/events.ex) uses Comn event structures and correlation context. LLMAgent has its own bus, event log and [DETS history](../../../github/llmagent/lib/llmagent/durable_log.ex). | Recording is asynchronous and event emission can suppress errors. For consequential actions, record intent before execution, then persist a correlated outcome and reconciliation state. |
| Coordinate work | [TupleSpace](../../../github/llmagent/lib/llmagent/tuple_space/tuple_space.ex) supports read, take and write. [Comn.Queue](../../../github/comn/lib/comn/repo/queue.ex) and [Stream](../../../github/comn/lib/comn/repo/stream.ex) supply work and event storage. | Add task ownership, expiry, stale-worker rejection and completion evidence. An Ad lease concerns provider availability. A work lease concerns who may commit a result. |

### Baseline before scoped files (e7106be)

In a temporary checkout I registered only the built-ins. [Builtins](../../../github/llmagent/lib/llmagent/tools/builtins.ex) produced 12 Ads. `LLMAgent.Anemos.verbs/0` listed 41 verbs. Every one of the 41 operational entries had empty input and output maps and nil preconditions and postconditions. Constraints and descriptions did contain useful information.

For a five-byte fixture named `sample`, Anemos described `RESOURCE_FS_FILE` with read, write and delete. It reported read as idempotent, write and delete as non-idempotent, and all three as local. The following call returned the content and metadata.

```elixir
alias LLMAgent.Tool.{Dispatcher, Policy}
Dispatcher.query("resource.fs.file", "read", %{"path" => "sample"},
  policy: %Policy{allow: ["resource.fs.file"]})
# {:ok, "hello", %{size: 5, path: "sample"}}
```

Omitting the policy returned `{:error, :forbidden, :not_allowed}`. The caller still had to learn the argument name from [Tools.File](../../../github/llmagent/lib/tools/file.ex). That module calls Elixir File directly. [Comn.Repo.File](../../../github/comn/lib/comn/repo/file.ex) already has handles, selectable backends and a [root resolver](../../../github/comn/lib/comn/repo/file/root.ex). Those semantics do not automatically carry through the LLMAgent tool.

### Where the paths diverge

- **Rules.** Anemos subscribes to Discovery and resolves ads at invocation. Its describe function already implements much of the presentation layer requested in the recommendation.
- **Conversation.** [LLMAgent](../../../github/llmagent/lib/LLMAgent.ex) translates a fixed map of legacy tool names to coordinates. For multi-Kind tools it can infer query from idempotency. A repeatable write is still an action. Declare the Kind per verb. The loop now honors the file verb’s explicit Kind. A non-file lookup miss can use the legacy module’s Ad through Dispatcher. No failed dispatch is retried via the legacy registry.
- **MCP.** [MCP.Connection](../../../github/llmagent/lib/llmagent/mcp/connection.ex) registers proxies in the legacy Tools registry. Treat projection into ToolAds as an explicit adapter responsibility and test visibility from rules and conversation separately.
- **Selection.** Dispatcher resolves a bare coordinate once before its approval step and invokes the resolved Ad. It also accepts an Ad directly. Passing the reviewed Ad keeps the provider pinned. Scoped file calls refuse a changed registration. Separate calls by coordinate can still select different providers.

## Coverage of all 71 proposed families

These are the nearest matches in the two repositories. **Direct** means a built-in performs at least one relevant operation. **Building block** means implementation machinery exists but the proposed domain contract still needs work. **Open** means no dedicated provider was identified. A shell, generic HTTP or arbitrary external discovery does not establish domain coverage. No row implies full conformance.

| Proposed families | Match | Reuse and remaining work |
| --- | --- | --- |
| `os.file` | Direct | Default file access reads, writes and deletes. Scoped mode provides revision-aware text reads and conditional replacement. resource.fs.events watches. Byte-range reads remain open. |
| `os.process`, `os.device` | Direct | resource.proc lists and inspects processes. resource.hardware.events actually queries devices, USB and PCI. Add stable identities and lifecycle operations. |
| `os.service` | Direct | function.systemd lists, checks status, starts, stops and restarts. Separate service state from readiness and boot configuration. |
| `os.directory`, `os.storage` | Building block | File handles and backends support content access. Define traversal, mounts, snapshots and restoration separately. |
| `os.environment`, `os.package`, `os.session` | Open | Environment inventory, package plans and interactive session semantics need providers. D-Bus introspection is useful transport. |
| `table.dataset` | Building block | Repo.Table and Column supply storage. Add typed ranges, relational operations and import diagnostics. |
| `document.content`, `document.review`, `document.pdf`, `sheet.range`, `presentation.slide` | Open | Providers must understand structure, revisions, layout and loss. File I/O only moves bytes. |
| `mail.message`, `calendar.event`, `meeting.record`, `workspace.share` | Open | Require audience, time, notification and delivery contracts. |
| `web.resource` | Direct | function.http GET and POST are a starting point. Expose final identity, representation, freshness and redirect history. |
| `web.transfer` | Building block | HTTP and files can carry data. Add progress, resume, integrity and destination guarantees. |
| `web.search`, `web.content`, `web.session`, `web.control`, `web.form` | Open | Add search, extraction, browser state and submission semantics at the relevant boundary. |
| `source.repository`, `source.symbol`, `source.change` | Open | Repo.Merkel.Git stores a content chain in Git. It does not expose a developer checkout, semantic symbol index or patch workflow. |
| `build.environment`, `build.artifact`, `test.suite`, `quality.check` | Building block | Exec and OSProcess can host project tools. Add reproducible inputs, diagnostics, test selection, exit interpretation and artifact identity. |
| `review.change`, `release.version` | Open | Add reviewed-revision identity, promotion conditions and channel state. |
| `agent.context`, `agent.memory` | Building block | Comn.Contexts associates request metadata. LLMAgent.Memory, ETS, Turn and durable history carry state. Add provenance, retention and context selection explanations. |
| `agent.model` | Building block | Turn, codecs, Generate and OpenAIChat support generation. Add eligibility by data location, budget and modality. |
| `agent.worker` | Direct | function.agent and AgentSupervisor support child lifecycle. Explicitly expose status and termination through each client and constrain delegation. |
| `work.task`, `work.lease` | Building block | TupleSpace, Queue and supervisors can coordinate work. Define ownership and acceptance semantics above them. |
| `agent.approval`, `agent.run`, `agent.output` | Building block | Dispatcher approvals, history and typed Turn content are pieces of an inspectable run. Add durable decisions, bounded replay and evidence-backed handoff. |
| `net.interface`, `net.name` | Direct | resource.network lists interfaces and resolves names. Add observation location, resolver view and effective configuration. |
| `fleet.asset`, `net.route`, `net.policy`, `system.config`, `system.identity`, `workload.instance`, `data.backup` | Open | Comn.Infra is a placeholder. Comn.Repo.Cmd defines useful verbs, while Cmd.Shell is unimplemented. Actual administration providers must supply desired and effective state. |
| `ops.service`, `ops.signal`, `ops.event` | Building block | systemd, telemetry, event subscriptions, durable history and Repo.Stream provide observations. Add service relationships, user impact, cursors and coverage. |
| `ops.objective`, `ops.alert`, `ops.incident`, `ops.rollout`, `ops.capacity`, `ops.runbook` | Open | Anemos can express policy and reactions. These domains still need state models, evidence and recovery semantics. |
| `security.access`, `security.credential` | Building block | Tool.Policy gates dispatch. Comn.Secrets supports secret operations. Effective enterprise rights, issuance, rotation and revocation require provider-specific lifecycle support. |
| `security.artifact`, `security.evidence` | Building block | Repo.Merkel, events and artifact identities can preserve records. Add provenance policy, custody, authorized readers and retention. |
| `security.baseline`, `security.advisory`, `security.detection`, `security.response`, `security.exception` | Open | Supply managed inventory, evidence sources, case lifecycle, scoped response and accountable exceptions. |

## First implementation milestone

The [scoped adapter](../../../github/llmagent/lib/llmagent/tool/adapter/scoped_file.ex) implements the file proof behind the existing coordinate. The host opts in by setting `:file_root` before startup. The [walkthrough](../../../github/llmagent/docs/TRYIT.md) runs entirely in a temporary workspace.

| Question | Result |
| --- | --- |
| Can two implementations share a contract? | Native Elixir and Comn return the same bytes and revision. Only the Comn provider accepts conditional replacement. |
| Can consumers discover the difference? | The action schema declares the Kind and arguments. A caller can require `conditional_replace: true` before choosing an Ad. |
| Does approval survive a provider change? | A changed registration invalidates the reviewed Ad. A newly ranked alternative cannot inherit that approval. |
| Do clients agree? | Dispatcher, Anemos and a conversation using a stub model return matching content, revision and provider identity in the fixture. |
| What does a dropped acknowledgment mean? | Read-back can establish the desired current bytes. Receipts do not establish durable exactly-once execution or identify the author of those bytes. |

The workspace assumes trusted local directories and cooperating writers on one BEAM node. This setting only scopes these providers. It leaves shell access, direct legacy module calls and other bindings under separate controls.

## Verification scope

The original source review ran 107 targeted Comn checks and 46 LLMAgent checks. After implementation, [eight focused integration tests](../../../github/llmagent/test/tools/scoped_file_test.exs) passed. The broader LLMAgent comparison passed 316 of 325 checks. The same nine Anemos failures occurred on the unmodified baseline. No live remote provider or full repository suite was required by the isolated file walkthrough.
