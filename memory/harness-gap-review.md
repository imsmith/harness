# Can the factory finish a job?

Architecture review · 24 December 2026 · Source inspection, no deployment changes

[Capability map](operation-implementation-map.md) · [Operation contracts](discoverable-operations.md) · [Skill dispositions](skill-recommendations.md)

**The unit of responsibility should be the job.** A user should be able to close a client, change models, correct an assumption or withdraw permission, then ask what remains owed. Today the strongest contract concerns a single operation. The pilot proved that two providers can read the same file. It left open who owns the requested outcome across time and across clients.

This is the decision explicitly deferred in [LLMAgent PRD question 1](../../../github/llmagent/arch/prd.md#open-questions). The [market requirements](../../../github/llmagent/arch/mrd.md) already put the job under policy within context. The [earlier gap inventory](../../../github/llmagent/arch/Remaining%20gaps,%20roughly%20ordered%20by%20impact.md) prioritizes registry retirement and dispatch events. Both become concrete dependencies of a resumable job.

## Follow-up experiment · 24 December 2026

LLMAgent `5f803fa` implements [one recoverable mission](../../../github/llmagent/docs/heading-mission.md).
The [fixture](../../../github/llmagent/test/tools/heading_mission_test.exs) exercises the
experiment below. The original findings describe the earlier revisions listed
under Review boundary.

### What the order supplied

Ian's [mission order](../../../Documents/remote.vault.001/src/097%20Orders%20of%20the%20System/50%20Orders,%20Missions/example.mission-order.md)
separates the commander's intent, a success condition, a named confirmer
and a finalization action. The [SMEAC glossary](../../../Documents/remote.vault.001/src/097%20Orders%20of%20the%20System/99%20Conversations%20with%20the%20Ghost/SMEAC-Based%20System%20Glossary.md)
distinguishes the goal from the policy and the resources. The
[July runtime note](../../../Documents/remote.vault.001/src/000%20Zettelkasten/20260716105710%20System%205%20as%20a%20Runtime%20Contract%20SMEAC%20Augmentation.md)
calls for machine-checkable constraints and durability. The pilot applies
these ideas to a title change without importing any network instructions.

The **order** says what must hold. The **checkpoint** says what we can
prove so far. An operator can read both through `HeadingMission.brief/1`.
A rule and a chat client can propose the same edit. The principal reviews
the diff. A Comn provider writes once, a native reader checks the intended
whole-file revision, and a local report closes the job. A fallback may
change how we observe an effect. It cannot authorize a second write.

### Issued orders and execution records

LLMAgent `5aba7b1` makes SMEAC the input contract. The
[order](../../../github/llmagent/lib/llmagent/mission_order.ex) fixes the
original assignment, intended outcome, execution instructions, support
and coordination. The [record](../../../github/llmagent/lib/llmagent/mission_record.ex)
binds execution events to that order by ID and content fingerprint.
One atomic checkpoint contains both. The heading executor reconstructs
current ownership and status by replaying the events without dispatch.
Reassignment leaves the original owner visible. Earlier flat checkpoints
are converted on the next successful transition.

The common contract also accepts a document preview order in a
[round-trip test](../../../github/llmagent/test/llmagent/mission_record_test.exs).
Only the heading mission has an executor. A plan name alone grants no
authority to run code.

### What happened when the worker died

| Last durable fact | What the next operator established |
| --- | --- |
| Intent, before dispatch | The original bytes remained. Outcome stayed unknown. |
| Intent, after replacement but before the reply | The desired bytes were present. Authorship stayed unknown. |
| Receipt, before independent confirmation | A fresh read confirmed the edit. Intervening changes prevented acceptance. |
| Final report, before acknowledgment | Reading the report was sufficient. The old approval could not dispatch again. |

A competing edit survived approval. Cancellation and reassignment invalidated
earlier decisions. A withdrawn provider, revoked policy and out-of-scope
proposal all stopped the change. Two concurrent approvals consumed one write.
The chat fixture used a scripted client and preserved the file contents as
one function observation. The rule ran in Anemos. An empty Agento session
record with read-only authority and no model reconciled a lost reply.

### What remains open

The session test loaded Agento's registry in the LLMAgent test VM. The
deployed dependency, toolbox, manual UI and cross-client authorization
still need the conformance check in section 3. This experiment covers
worker loss on one node. It assumes a trusted host, protected checkpoint
directory and cooperating writers. It does not establish power-loss
durability or enforce data destinations across chat, logs and remote models.

Policy intersection and child inheritance now narrow dispatch. A running
child still needs a revocation mechanism and a shared budget. Before
generalizing to plans, test an operation where reading current state
cannot establish completion and an operator must resolve uncertainty.

## Four things to address before adding more providers

### 1. Preserve who said what

[LLMAgent](../../../github/llmagent/lib/LLMAgent.ex) records a tool response with the function role, sends it to itself as a prompt, then appends it as a user message. The prompt path also creates a new request and emits a prompt event. [Agento's turn loop](../../../github/agento/lib/agento_web/harness/turn.ex) appends the function result once. The two paths give the same observation different provenance.

Separate a new user request from continuation after a tool call. Keep user intent, retrieved evidence, tool observations, model proposals, approvals and policy as distinct records. Preserve a stable job ID across attempts. A result can inform a decision. It cannot grant permission. Store large outputs once and pass scoped excerpts or references to the model.

**Acceptance check.** A fixture file contains a sentence formatted as an instruction. After reading it, the transcript still has exactly one user request, one tool observation and the original scope. Repeat after a checkpoint, a context summary and a client switch.

### 2. Make delegation monotonically narrower

[Policy.intersect/2](../../../github/llmagent/lib/llmagent/tool/policy.ex) chooses an allow list by length. Its own example retains a wildcard where one input only allows a specific coordinate. Empty lists also receive special treatment. Separately, [child creation](../../../github/llmagent/lib/tools/agent.ex) passes the requested tool list to the child. A maximum spawn depth limits nesting, not authority.

For a first implementation, evaluate every candidate against each applicable policy. Require all to permit it, retain every required approval, and reevaluate current authority after a wait. Carry the parent’s remaining budget and data-access boundaries with the assignment. Keep the scope of a resource distinct from the name of a tool.

**Acceptance check.** For every tested request, a child allowed to act implies that both the parent and the delegation permit the exact effect. Include disjoint scopes, empty grants, wildcard overlap, expired delegation and revocation during approval.

### 3. Make the clients agree on the operation

Agento's [dependency declaration](../../../github/agento/mix.exs) and [lockfile](../../../github/agento/mix.lock) select a Git dependency at LLMAgent `e7106be`. Its README describes a local path. The scoped implementation landed later at `2feb3a4`. An upgrade alone would leave two mismatches.

- [Harness.Toolbox](../../../github/agento/lib/agento_web/harness/toolbox.ex) filters on the provider ID prefix `builtin.` and resolves the name by constructing that ID. Both scoped providers have `scoped.file.*` IDs. The toolbox also derives Kind from idempotency.
- [ToolsLive](../../../github/agento/lib/agento_web/live/tools_live.ex) calls the selected module's `perform/2` directly. That path does not apply the scoped provider contract. A manual operator may have broader privileges, but those should be explicit and recorded.

Put action resolution and the policy-filtered view in LLMAgent. Give Agento, rules, CLI and chat the same operation identity. Let them choose how to present it. Expose both the authority responsible for a decision and the reason a provider was selected or excluded, within disclosure limits.

**Acceptance check.** Feed one fixture through direct dispatch, Anemos, LLMAgent conversation, Agento harness and manual UI. With identical principal, policy and target, all five must agree on eligibility, revision and effects. Repeat with a denied write and a withdrawn provider. Verify that the provider received no denied call.

### 4. Make the next step recoverable

[DurableLog](../../../github/llmagent/lib/llmagent/durable_log.ex) preserves history. [Events](../../../github/llmagent/lib/llmagent/events.ex) records asynchronously. [ScopedFile](../../../github/llmagent/lib/llmagent/tool/adapter/scoped_file.ex) returns a receipt after verification. A crash can still separate an effect from the record of its outcome. Conversation restoration cannot resolve that ambiguity by itself.

Before a consequential dispatch, durably record the intended effect, selected contract, authority, expected revision and reconciliation method. Persist the observed outcome separately. A crash with outstanding intent means reconciliation is required. A delivered email and an absent receipt illustrate why a second attempt cannot be the default. Replay of the trace must be observational.

**Acceptance check.** Stop the worker before invocation, after the effect, after verification and before acknowledgment. Restart under a different client. For each stop, the system must name the last known state and a safe next step, including when the effect is genuinely unknown.

## Smallest useful job contract

Use one linear job with a named owner before building a general plan graph. Keep these facts across restarts.

| Record | Minimum information |
| --- | --- |
| Request | Principal, original instruction, accepted scope, desired outcome, acceptance check, current revision |
| Assignment | Responsible performer, delegated rights, deadline, remaining shared budget, ownership generation |
| Context | Source references, revisions, authority class, sensitivity, permitted destinations, expiry |
| Attempt | Task and attempt IDs, chosen provider and version, preconditions, approval reference, expected effect |
| Observation | What was seen, by whom, when, against which revision, with what uncertainty |
| Disposition | Accepted, rejected, blocked, canceled or awaiting reconciliation, plus outstanding effects and next owner |

A participant should be able to answer six questions in ordinary language. What did I ask for? What changed? What evidence supports that? What is still running? What needs my decision? What can I safely undo?

## Responsibilities that commonly fall between components

| Missing agreement | Failure to test | First owner |
| --- | --- | --- |
| Corrections and cancellation | The user changes the target while a worker is waiting. An obsolete worker cannot commit. Already completed effects remain visible. | LLMAgent job state, Agento controls |
| Context selection and compaction | An old summary conflicts with a newer correction. Preserve the newer source, show the conflict and explain discarded context. | LLMAgent, harness context |
| Data handling | A local read is allowed but sending its contents to a remote model or persistent log is forbidden. Check each destination separately. | Policy, model routing, event sinks |
| Resource ownership | Two valid jobs edit the same artifact. Detect the collision and prevent the former owner from writing after reassignment. | LLMAgent and resource provider |
| Bounded execution | A rule observes its own effects or a parent delegates repeatedly. Charge descendants to one budget and stop on repeated lack of progress. | LLMAgent, Anemos |
| Human intervention | A person asks to pause, inspect, edit, resume or take over. Preserve a checkpoint and revalidate approvals against the changed plan. | Agento and LLMAgent |
| Outcome verification | Every call succeeds but the requested artifact is wrong. Report failure against the user's acceptance condition. | Domain verifier and job owner |
| Portability | Swap model, client or provider. Measure equivalent outcomes, policy decisions, cost, latency and corrections per completed job. | Shared conformance fixtures |
| Discovery at scale | Hundreds of valid verbs crowd a small model's prompt. Present a task-specific shortlist, allow expansion and expose omissions. | LLMAgent discovery and clients |

There is useful machinery already. [Agento sessions](../../../github/agento/lib/agento_web/harness/session.ex) hold a conversation and tool policy. Its turn loop has an eight-round limit. [Anemos scheduling](../../../github/anemos/lib/anemos/runtime/scheduler.ex) bounds timer use. Comn supplies [queues](../../../github/comn/lib/comn/repo/queue.ex), [streams](../../../github/comn/lib/comn/repo/stream.ex) and [context](../../../github/comn/lib/comn/contexts.ex). Reuse these where their guarantees fit. A session timeout, timer limit and job budget have different owners and lifetimes.

## The experiment I would run next

**Request.** Change one heading in a temporary note, preserve everything else, show the diff and stop without publishing.

1. Have a deterministic rule and a conversational client independently propose the same edit against a known revision. Run each on a fresh copy. The verifier checks the expected diff and all other bytes.
2. Introduce a competing edit before approval. Require a conflict, preserve the other edit and make the revised proposal visible.
3. Cancel while approval is pending. Reassign the job. A late response from the old worker must have no effect.
4. In another run, interrupt after replacement but before the reply. Resume from Agento with a different model or no model. Reconcile against the intended content without repeating the write. Keep authorship unknown if the evidence only proves current state.
5. Repeat with the destination outside the permitted scope and with a provider withdrawn during approval. Require a refusal and no unrelated side effects.

The experiment passes when a second operator can account for every change and outstanding obligation without reconstructing a chat. Then try a structurally different domain such as document rendering. Defer a general scheduler, additional bindings and a wholesale skill port until the experiment shows which abstractions are necessary.

## Review boundary

Read-only inspection of Comn `0df35e1`, LLMAgent `8d989ad`, Agento `702e88f` and Anemos `18a2428`. Paths assume Ian's local checkouts. The scoped file pilot tested three invocation paths. Agento upgrade behavior is inferred from source. This review did not exercise deployed services, test policy enforcement in production or run the proposed interruption scenarios.
