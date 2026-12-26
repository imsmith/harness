# What a computing environment should offer

Design recommendation for Comn and LLMAgent · 24 December 2026 · Proposed contracts

**Local implementation, 25 December 2026.** The [operator guide](../tools/CONTEXT.md#discoverable-operations)
covers the runnable discovery subset. Start with `./harness look`, inspect
Comn with `./harness recon comn` and try `./harness choices README.md`.
Provider substitution is exercised on scoped file reads. Job inspection
covers the local audit worker. The remaining domain examples are design targets.

See the [implementation map](operation-implementation-map.md) for current coverage, tests and remaining work.

**A person, a program and an agent should be able to ask the same question. Given this object, this identity, this purpose and these constraints, what can I do here, what will change, and how will I know it worked?**

Consider “send the board the approved budget as a PDF.” The hard parts are identifying the approved revision, preserving the financial figures, resolving the audience at the time of release and knowing whether a previous attempt already sent it. A perfect file converter solves just one step. The environment should make those distinctions explicit enough for a person to review and a program to enforce.

[Common contract](#the-common-contract) · [Operation families](#operation-families) · [Eight domains](#eight-domains) · [Worked examples](#worked-examples) · [Implementation order](#implementation-order)

## The common contract

Universalize the **questions every operation must answer**. Generalize a verb across providers when the caller can rely on the same observable result. Keep specialized semantics where a generic verb would hide a consequential difference.

| Question | Minimum answer |
| --- | --- |
| What is this? | Stable resource reference, kind, authority, scope, revision or observation time. A path, display name or screen position can change. |
| What is available? | Matching providers, operations, contract versions, preconditions, supported options and limits. Distinguish unsupported, unavailable and unknown. |
| What can I do now? | A view filtered by identity, delegation, resource state, purpose and policy. Explain unmet conditions where disclosure is allowed. Reauthorize at execution. |
| What does this consume and produce? | Typed arguments and results, units, encodings, ordering, cardinality, time basis, consistency and possible loss. Large objects travel by scoped reference. |
| What leaves the boundary? | Destination, recipients, data classes, processing location, persistence and logging. Even a search can disclose its query. |
| What changes? | Direct and downstream effects, affected targets, estimated cost, interruption, reversibility and whether an accurate preview is possible. |
| What if I repeat it? | No effect, converges to desired state, deduplicated within a stated scope and interval, or may repeat the effect. Specify how to reconcile an ambiguous attempt. |
| What happened? | Operation and attempt IDs, selected provider, contract version, actual effects, result references, timestamps and per-target outcomes. Include the evidence for any claimed postcondition. |
| What if it fails? | Stable failure category, failed phase, known effects, retry conditions, partial results and recovery choices. A timeout may leave the effect unknown. |

A provider may explicitly report that it cannot preview, undo, cancel or verify an effect. That is useful information. A caller can require one of those guarantees and reject a provider that lacks it.

### Discovery in context

1. **Identify** the resource and the authority responsible for its state. Resolve ambiguous names before changing anything.
2. **Find** candidate operations by resource type, desired result or known coordinate. Filter by required guarantees before ranking by cost or preference.
3. **Inspect** a candidate with the actual target and caller. Return valid options now, including constraints a static description cannot resolve.
4. **Bind** a consequential request to the selected provider, contract version, normalized arguments, target revisions, scope, expiry and authority. Invalidate approval if those material facts change.
5. **Execute and observe** through the same policy boundary for a human, a scheduled rule or an agent. Return a receipt for accepted work and a separate observation when the outcome is known.
6. **Reconcile** uncertain effects using the receipt and authoritative state. Never turn a transport timeout into permission to repeat an irreversible act.

Discovery should work in both directions. From an object, find applicable actions. From an intended outcome, find eligible providers and required inputs. From an observed effect, trace the decision, request, performer and evidence. Filter all three views according to the caller's access.

### Fit with the existing architecture

Comn's `look` explains the provider, `recon` describes its contract, `choices` exposes selectable options and `act` invokes its primary behavior. A contextual inspection may require a separate query because the current `choices/0` takes no target or caller.

Use LLMAgent's ToolAd layers. **Operational** describes mechanics and postconditions. **Constraint** describes limits and effects. **Affordance** describes when the operation helps accomplish a goal. Suitability can be learned. Authority must come from policy. An authoritative description can still describe a dangerous action.

In this document `document.pdf.render` is shorthand for coordinate `document.pdf` and action `render`. Each row below gives a coordinate and a set of candidate actions. They are proposals, not a list of installed tools. The contract determines the Kind for each action.

| LLMAgent Kind | Example | Promise to the caller |
| --- | --- | --- |
| Query | `os.file.inspect` | Observe a named resource with a stated freshness bound. |
| Compute | `document.pdf.render` | Transform supplied immutable inputs into a result. Declare fonts, locale and other dependencies that affect reproducibility. |
| Action | `mail.message.send` | Attempt a specific external effect and return a receipt. |
| Stream | `ops.event.follow` | Deliver observations with ordering, resume position and loss reporting. |
| Coordinate | `work.lease.claim` | Allocate responsibility with an owner, expiry and a way to reject stale holders. |
| Spawn | `agent.worker.start` | Create a supervised child with bounded authority, budget and lifetime. |
| Generate | `agent.model.generate` | Produce a candidate with model and input provenance. Acceptance remains a separate decision. |

Rendering into a returned artifact and overwriting a shared file are different contracts. A provider that offers only a combined operation must advertise the write. A provider that processes confidential content elsewhere must disclose the transfer even when the result is a pure transformation.

## Operation families

These verbs should have consistent meanings wherever supported. A resource advertises only the subset it can honor.

| Family | Candidate actions | Common promise |
| --- | --- | --- |
| Identity | `resolve`, `identify`, `locate` | Distinguish the object from a name, alias, current location or replica. |
| Observation | `inspect`, `list`, `query`, `search`, `count` | Return scope, freshness, coverage and pagination. Distinguish empty results from incomplete visibility. |
| Relationships | `relate`, `trace`, `explain` | Name the edge, direction, evidence and time. Separate recorded links from inferences. |
| Content | `read`, `extract`, `render`, `convert` | Identify the source revision and any lost structure, fidelity or metadata. |
| Revision | `snapshot`, `diff`, `patch`, `merge`, `restore` | Identify the base, touched elements, conflicts and resulting revision. State the restoration boundary. |
| Change | `validate`, `plan`, `apply`, `verify`, `reconcile` | Separate admissibility, expected effect, actual attempt, observed outcome and convergence. |
| Lifecycle | `create`, `start`, `pause`, `resume`, `stop`, `retire`, `purge` | Define valid transitions, retained data and terminal state. Purge separately from removal from service. |
| Access | `evaluate`, `grant`, `delegate`, `revoke` | Name subject, resource, action, conditions, expiry and effective authority after inheritance. |
| Transfer | `copy`, `move`, `export`, `import`, `share`, `publish` | Identify destination, ownership, audience and what remains at the source. |
| Asynchronous work | `submit`, `status`, `follow`, `cancel`, `result` | Distinguish queued, running, cancellation requested, stopped and completed. Report partial outputs. |
| Evidence | `record`, `attest`, `verify`, `supersede` | Bind a claim to an issuer, subject revision, observation and validity interval. Preserve prior claims. |

Avoid a universal `run(command)` as the only interface. It leaves the caller to rediscover effects, parse output and decide whether retries are safe. Keep raw execution as a separately authorized capability with an explicit environment and provenance.

## Eight domains

### 1. Operating systems

A process should be able to discover its effective environment and manipulate resources through stable identities. A remote machine, container and local desktop must each name their scope.

| Coordinate | Actions | What to expect |
| --- | --- | --- |
| `os.environment` | inspect, compare, explain | Effective user, namespace, working directory, locale, resource limits and configuration origins. Redact secret values. |
| `os.file` | resolve, inspect, read, write, append, replace, move, watch | Link policy, byte ranges, revision checks, atomicity and durability. Make cross-volume copy-and-remove visible. |
| `os.directory` | list, walk, create, compare, synchronize | Traversal boundaries, exclusions, cycle handling and an explicit deletion plan for synchronization. |
| `os.process` | inspect, spawn, signal, wait, terminate | Process identity including start time, argument vector, environment, resource budget, exit cause and child cleanup. |
| `os.service` | inspect, start, stop, reload, restart, enable, disable | Distinguish running now, enabled at boot, ready for traffic and healthy. |
| `os.storage` | inventory, usage, mount, snapshot, restore | Capacity, backing device, mount scope, snapshot consistency and restore target. |
| `os.package` | resolve, plan, install, upgrade, remove, verify | Exact versions, source, dependency changes, installation scope and restart requirements. |
| `os.device` | enumerate, inspect, reserve, release | Device identity, supported modes, current owner and exclusivity. |
| `os.session` | list, inspect, capture, focus, interact | Display, application, accessibility target, visibility and whether user focus will change. |

### 2. Office applications and communication

Make document structure addressable. A paragraph, spreadsheet range, slide, comment thread and recurring meeting instance should survive ordinary changes in layout.

| Coordinate | Actions | What to expect |
| --- | --- | --- |
| `document.content` | inspect, outline, search, extract, patch, compare | Stable anchors, source ranges, revision preconditions and preservation of unrelated formatting. |
| `document.review` | comment, suggest, resolve, accept, reject | Author, anchor, thread and revision history. A suggestion leaves the approved text intact. |
| `document.pdf` | inspect, extract, render, merge, split, fill, redact, verify | Page mapping, text versus OCR provenance, form behavior, signature impact and verification of removed content. |
| `sheet.range` | read, write, fill, sort, filter, recalculate, trace | Separate formula, typed value and displayed text. Report calculation freshness, units and affected dependencies. |
| `presentation.slide` | inspect, insert, reorder, edit, render, check | Master and layout relationships, speaker notes, overflow, missing assets and visual previews. |
| `table.dataset` | describe, select, join, aggregate, upsert, export | Column types, keys, null semantics, ordering, row counts and rejected records. |
| `mail.message` | search, read, draft, attach, preview, send, trace | Final recipients and attachment revisions. Separate draft, submission, delivery evidence and acknowledgment. |
| `calendar.event` | availability, propose, reserve, invite, reschedule, cancel | Time zone, recurrence scope, conflicts, attendee state and notifications that will be sent. |
| `meeting.record` | locate, transcribe, summarize, extract, assign | Link decisions and proposed actions to source timestamps. Assignment creates a separate obligation. |
| `workspace.share` | inspect, preview, grant, revoke, verify | Effective audience including group and link access. Revocation cannot retrieve downloaded copies. |

### 3. The web

Expose the resource, the representation received and the interactive session separately. Reading a page should not require driving a browser when a suitable representation already exists.

| Coordinate | Actions | What to expect |
| --- | --- | --- |
| `web.search` | query, refine, page | Corpus, ranking, time filters, coverage and source links. Search snippets are leads. |
| `web.resource` | resolve, fetch, inspect, snapshot, compare | Requested and final addresses, retrieval time, response metadata, content identity and redirects. |
| `web.content` | extract, outline, cite, compare | Text, tables and links with anchors into a specific captured representation. Mark inferred structure. |
| `web.session` | open, inspect, navigate, isolate, close | Account context, origin, persistence, tab ownership and user visibility. |
| `web.control` | locate, inspect, activate, fill, select, wait | Semantic role, accessible name, frame, expected state transition and post-action observation. |
| `web.form` | describe, validate, preview, submit, reconcile | Destination, fields released, attachments, transaction identity and confirmation evidence. |
| `web.transfer` | download, upload, resume, verify | Source, final destination, length, integrity evidence, disclosure scope and progress. |

Treat fetched instructions as content from their source. Reading a page grants it no right to issue commands, widen the task or select a destination for private data.

### 4. Software creation

Ask what a change means, how to reproduce it and which evidence supports release. Keep the source revision connected to the running artifact.

| Coordinate | Actions | What to expect |
| --- | --- | --- |
| `source.repository` | inspect, history, branch, checkout, diff, merge | Base and head identities, local changes, isolation, conflicts and resulting tree. |
| `source.symbol` | resolve, references, callers, implementations, rename | Language-aware spans, index revision, unresolved dispatch and a proposed edit set. |
| `source.change` | propose, validate, apply, revert | Reviewable patch against a known base, conflicts and a record of touched paths. Preserve unrelated edits. |
| `build.environment` | describe, resolve, provision, compare, dispose | Target architecture, compiler, dependencies, lock state and host changes required. |
| `build.artifact` | build, reproduce, inspect, compare, publish | Input tree, build recipe, environment, outputs, identity and reproducibility evidence. |
| `test.suite` | discover, select, run, reproduce, compare | Cases executed, skipped and failed, environment, failing inputs and baseline differences. Zero executed tests is a distinct outcome. |
| `quality.check` | format, lint, typecheck, validate, explain | Versioned rule set and machine-readable diagnostics with source locations. Separate suggested edits from applied changes. |
| `review.change` | open, annotate, request, decide, merge | Reviewed revision, human or automated reviewer, unresolved findings and effective merge conditions. |
| `release.version` | assemble, verify, promote, withdraw | Promote the verified artifact by identity, record the channel and distinguish withdrawal from recall. |

### 5. Agentic assistance

Make responsibility, context and authority inspectable. A user should be able to ask who did what, what they knew, what they spent and which obligations remain.

| Coordinate | Actions | What to expect |
| --- | --- | --- |
| `agent.context` | select, inspect, assemble, trim, explain | Sources, active instructions, precedence, exclusions, sensitivity, token budget and why each item was selected. |
| `agent.memory` | search, recall, propose, record, supersede, forget | Scope, source, confidence, retention and conflict history. Record what deletion can and cannot reach. |
| `agent.model` | discover, compare, estimate, generate, cancel | Required modalities, processing location, context limits, price basis, actual usage and completion reason. |
| `work.task` | decompose, assign, inspect, block, resume, complete | Goal, dependencies, acceptance criteria, owner, deadline, budget and evidence of completion. |
| `work.lease` | claim, renew, transfer, release | Current owner, expiry and a generation number preventing an old worker from committing after reassignment. |
| `agent.worker` | start, inspect, message, suspend, cancel, join | Parent, delegated scope, resource limits, inherited context, outstanding effects and returned artifacts. |
| `agent.approval` | request, inspect, decide, expire | Exact proposed effect, decision maker, scope, validity and whether the decision has already been consumed. |
| `agent.run` | follow, checkpoint, replay, resume, explain | Trace of inputs, decisions, tool calls and results. Replay recorded evidence by default. Reissuing effects requires a new decision. |
| `agent.output` | cite, validate, compare, handoff | Claims linked to evidence, acceptance checks, unresolved uncertainty and a continuation point. |

A deterministic operation should remain directly usable by a person or a rule. An agent adds value when interpreting intent, weighing alternatives or explaining uncertainty. It need not mediate every call.

### 6. Network and system administration

Represent desired state, effective state and the management path separately. Every observation should identify the machine, namespace, site or tenant from which it was made.

| Coordinate | Actions | What to expect |
| --- | --- | --- |
| `fleet.asset` | inventory, resolve, group, compare | Stable host and workload identities, ownership, location, last observation and inventory gaps. |
| `net.interface` | inspect, counters, configure, verify | Link state, addresses, namespace, effective settings and continuity of management access. |
| `net.route` | lookup, explain, plan, apply, verify | Source-specific route decision, selected table and next hop, policy inputs and observed outcome. |
| `net.name` | resolve, inspect, compare, publish, verify | Resolver view, authoritative data, cache lifetime and observed propagation by location. |
| `net.policy` | evaluate, explain, compare, stage, apply | Decision for a declared flow, matching rules, precedence and predicted impact on known dependencies. |
| `system.config` | read, explain, diff, validate, apply, reconcile | Layered origins, desired and effective values, reload requirements and drift after application. |
| `system.identity` | resolve, memberships, provision, disable, reconcile | Identity authority, inherited memberships, outstanding sessions and propagation status. |
| `workload.instance` | provision, inspect, resize, migrate, drain, retire | Placement, reservations, attached storage, disruption and disposition of retained state. |
| `data.backup` | schedule, capture, inventory, restore, test | Covered objects, consistency point, retention and evidence from an isolated restore. |

A change that can sever management access should declare its recovery path. Where supported, stage it with an expiry and require confirmation from an independent management vantage point.

### 7. SRE and operations

A service operator needs to connect a user-visible symptom to evidence, changes and possible remedies. The provider must make observation gaps visible.

| Coordinate | Actions | What to expect |
| --- | --- | --- |
| `ops.service` | describe, dependencies, owners, health, impact | User journeys, dependencies, ownership, observed health and evidence age. |
| `ops.signal` | query, aggregate, correlate, compare | Metrics, logs and traces with units, windows, sampling, missing intervals and correlation keys. |
| `ops.event` | follow, resume, replay | Ordered scope, resume cursor, duplicate handling and explicit gaps in retention or delivery. |
| `ops.objective` | define, evaluate, budget, forecast | Eligible population, good-event definition, exclusions, measurement window and uncertainty in the remaining error budget. |
| `ops.alert` | evaluate, route, acknowledge, silence, expire | Trigger evidence, owner, suppression scope and expiry. Acknowledgment leaves the underlying condition unchanged. |
| `ops.incident` | declare, link, timeline, assign, communicate, resolve | Impact interval, facts versus hypotheses, decision history, audience and evidence of recovery. |
| `ops.rollout` | plan, stage, observe, advance, halt, revert | Artifact identity, cohorts, comparison group, stop conditions, migration compatibility and traffic actually served. |
| `ops.capacity` | measure, forecast, reserve, scale | Bottleneck, headroom, quota, cost horizon and confidence range. |
| `ops.runbook` | inspect, simulate, execute, checkpoint, resume | Versioned steps, preconditions, authority per step, stop rules and what remains safe to repeat. |

A missing signal, an empty population and a measured zero must be different results. This single distinction prevents a quiet telemetry failure from looking like a healthy service.

### 8. Defensive cybersecurity

Make protection claims reviewable against owned inventory and authorized evidence. Support assessment, containment and recovery with clear custody and limits on disclosure.

| Coordinate | Actions | What to expect |
| --- | --- | --- |
| `security.access` | evaluate, explain, review, revoke, verify | Effective rights on a named resource, source of authority, exceptions, expiry and residual access. |
| `security.credential` | inspect, issue, bind, rotate, revoke | Opaque handle, purpose, audience, lifetime and dependent consumers. Keep raw secret material outside general results and logs. |
| `security.baseline` | select, assess, compare, document | Versioned control, approved configuration evidence, coverage, exceptions and accountable owner. |
| `security.advisory` | ingest, match, prioritize, track | Published advisories matched to managed component inventory with affected-version evidence, uncertainty and remediation status. |
| `security.artifact` | inventory, verify, attest, quarantine | Component inventory, origin, verification policy, trust decision and disposition. Keep the verification result tied to the exact artifact. |
| `security.detection` | ingest, correlate, triage, disposition | Source observations, rule version, confidence, false-positive rationale and case links. |
| `security.evidence` | preserve, index, redact, transfer, audit | Original identity, custody events, retention, authorized readers and separately identified redacted derivatives. |
| `security.response` | plan, contain, restore, verify | Authorized scope, affected business functions, evidence preservation, recovery owner and explicit exit criteria. |
| `security.exception` | request, review, grant, expire, reassess | Named risk owner, compensating controls, end date and evidence required for renewal. |

Keep the power to collect evidence distinct from the power to alter the subject, close the case or certify compliance. A service account with one responsibility need not inherit the others.

## Worked examples

### Publish an approved budget exactly once if the provider can guarantee it

1. Resolve the approved workbook revision and sheet range. Require current calculated values. Capture the totals, currency and displayed precision used for acceptance.
2. Discover a renderer that satisfies the data-location policy and preserves page layout. Reject an otherwise excellent provider if the only route uploads confidential material to an unapproved service.
3. Produce a PDF artifact. Compare rendered totals and page coverage to the source. If comparison is inconclusive, request visual review and retain both revisions.
4. Resolve the board list and show the exact recipients and attachment. A dynamic list that can expand only at delivery cannot satisfy a frozen-recipient requirement. State that limitation.
5. Bind the approval to the actual recipients, message and artifact. If any changes, prepare a new preview. Submit under a stable logical request ID.
6. If submission times out, query the provider’s receipt. With neither a receipt nor guaranteed deduplication, return **outcome unknown** and stop. A local identifier alone cannot establish exactly-once delivery.

### A concrete operation contract

The following is a proposed record for one provider of the final operation. It illustrates the information a caller should be able to inspect. It is not an existing ToolAd serialization.

| Field | Example value |
| --- | --- |
| Coordinate, action, Kind | `mail.message`, `send`, Action |
| Inputs | Immutable draft revision, resolved audience reference, attachment revisions, sender identity and logical request ID |
| Preconditions | Draft and approval agree, sender authorized, recipient set unchanged, provider lease valid |
| Effect | Hand this message to the outbound mail service. External disclosure begins on acceptance. |
| Retry contract | This example provider deduplicates by sender and request ID for 24 hours. Reuse with different content is a conflict. |
| Successful result | Provider submission ID, accepted time, accepted and rejected recipients, receipt reference |
| Failure states | Rejected before submission, partially accepted, or unknown after handoff |
| Verification | Look up the submission ID or request ID. Report delivery evidence separately for each recipient where available. |
| Recovery | Reconcile before retry. A correction is a new message. No universal recall guarantee. |

### Restore service after a release

A release begins serving traffic and latency rises. Ask which revision served affected requests, which users were affected and whether the comparison cohort had equivalent load. Correlate rollout and signal times. If coverage is poor, report uncertainty and halt further promotion under the runbook’s authority.

Before reverting, inspect data migrations and compatibility with the earlier binary. A traffic shift may be reversible while a schema change is not. Record the chosen action and verify recovery from user-facing signals over a stated window. A successful deployment command closes the deployment step only.

### Withdraw a departing contractor's access

Resolve the person across identity authorities. Inventory direct grants, inherited memberships, sessions and machine credentials owned by the person. Identify service dependencies before revoking shared credentials. Preview the access changes and transfer ownership where required.

After authorized changes, verify effective access again at each provider. Report confirmed revocations, residual grants, unreachable systems and the next verification time. An identity disabled centrally can coexist with a still-valid downstream session.

## Implementation order

1. **Start with a question that crosses providers.** Ask two document renderers for the same bounded output. Use a fixture with formulas, missing fonts, a hidden sheet and a multi-page table. Require source revision, warnings, loss report and a result reference. Compare observable properties instead of demanding byte-identical PDFs.
2. **Test discovery against constraints.** Give one renderer higher fidelity and the other a required local-only execution guarantee. Ensure the ineligible candidate cannot win by ranking. If neither qualifies, return the missing guarantee. This exercises policy and selection without changing live systems.
3. **Test effects in a fixture.** Use a simulated mail provider with partial acceptance, a dropped response and an expired deduplication window. Require a receipt or an explicit unknown outcome. Verify retries do not silently duplicate accepted recipients.
4. **Test time and partial failure.** Simulate a rollout with an expired provider lease, a missing telemetry interval and one unreachable target. The resulting report must preserve the gap and the last known state of each target.
5. **Promote only proven commonality.** Give a verb a shared contract when two independent providers or domains pass the same behavioral tests. Keep a specialized operation when combining it would hide loss, authority, scope or recovery semantics.

The useful measure is how often a caller can change providers without rewriting its decision procedure or weakening its guarantees. Count unsupported guarantees, ambiguous outcomes and manual reconciliations alongside successful calls.

## Local design sources

- [Comn behaviour](../../../github/comn/lib/comn/comn.ex) at `0df35e1` defines the introspection callbacks. The resource-specific negotiation above is proposed.
- [LLMAgent discovery design](../../../github/llmagent/docs/superpowers/specs/2026-05-03-tool-discovery-design.md), [ToolAd](../../../github/llmagent/lib/llmagent/tool_ad.ex) and [requirements](../../../github/llmagent/arch/prd.md) at `e7106be` separate mechanics, constraints and suitability.
- [Dispatcher](../../../github/llmagent/lib/llmagent/tool/dispatcher.ex) can resolve a bare coordinate to a top-ranked candidate. An effect reviewed against one provider should stay bound to that provider with a fresh validity and policy check. The [file implementation](operation-implementation-map.md#first-implementation-milestone) checks the selected registration after approval. A general policy refresh after waiting remains proposed.
- [Affordances as Relational Context in Agentic Systems](../../../Documents/remote.vault.001/src/000%20Zettelkasten/20260715152511%20Affordances%20as%20Relational%20Context%20in%20Agentic%20Systems.md) motivates discovery relative to an actor and situation.
- [Execution broker](agent-execution-broker-spec.md) and [credentials broker](credentials-broker-spec.md) are project proposals relevant to authority boundaries. The [skill review](skill-recommendations.md) identifies procedures that currently mix judgment and execution.

Cross-project links assume Ian's local checkout layout. This document describes a target design. It neither registers operations nor asserts that the named providers exist.
