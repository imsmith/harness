# Parallel missions, automatic switches and distributed workers

Design review · 24 December 2026 · LLMAgent 34587ad and ExCpn f65041e

**Keep one authority for each mission's committed history.** Let workers
execute independent steps anywhere the order permits. Make automatic
switching a power explicitly delegated by the issuer. Give the owner of
each shared resource the last word on whether a write is still authorized.

This extends the [scheduling review](scheduling-and-policy.md) and the
[implemented scheduler](../../../github/llmagent/docs/scheduling.md).
All execution changes below are proposals.

## One experiment for all three questions

Use the [deterministic build note](../../../Documents/remote.vault.001/src/000%20Zettelkasten/20260715180038%20Petri%20net%20for%20deterministic%20build%20workflows.md)
and the [concurrency note](../../../Documents/remote.vault.001/src/000%20Zettelkasten/20260716001139%20Sequence%20%26%20Concurrency%20Workflows%20as%20Petri%20Nets.md)
as the starting point. From one immutable source revision, run tests and
build documentation independently, verify both, then produce one local
report. Publish nothing. Give each branch a private output directory.

Suppose the documentation worker disappears while tests are running.
The order permits a local documentation build. What should happen?

- Keep the tests running. Their inputs and output ownership have not changed.
- If the first renderer never started, assign the local renderer. If it may
  still be running, a second computation requires explicit permission to
  spend the extra budget, isolated outputs and no shared external effects.
  Otherwise reconcile first.
- Accept one verified documentation artifact for the current source and
  method. Preserve a late result as evidence. Prevent it from overwriting
  the selected artifact or satisfying the join twice.
- Produce the report only after both branches prove the same revision,
  all required effects are accounted for and finalization is authorized.

This distinguishes changing a provider, replacing a branch and abandoning
a whole plan. Use the smallest change authorized by the order.

## What breaks if we simply add workers

| Current implementation | Consequence under concurrency | Required change |
| --- | --- | --- |
| [Last event determines mission state](../../../github/llmagent/lib/llmagent/mission_scheduler.ex#L98) | Completing one branch can hide another outstanding attempt. | Derive a set of active attempts and separate mission disposition from attempt state. |
| [One resource key per order, capacity counts keys](../../../github/llmagent/lib/llmagent/mission_scheduler.ex#L121) | Two readers may waste capacity or two writers may alias one destination. | Count worker slots, resource reservations and unresolved effects separately. |
| [Intent saves the entire next marking](../../../github/llmagent/lib/llmagent/mission_scheduler.ex#L170) | Two valid results computed from the same snapshot clobber each other. | Reserve exact input occurrences and commit output deltas against current state. |
| [Switch uses the last verified transition](../../../github/llmagent/lib/llmagent/mission_scheduler.ex#L309) | Completion order determines eligibility even when verified facts are identical. | Declare entry conditions over verified facts, outstanding effects and affected branches. |
| [Node-local transaction and file replacement](../../../github/llmagent/lib/llmagent/mission_scheduler.ex#L365) | Two nodes can each admit the same work. | One committing authority, then replicated conditional commits if failover becomes necessary. |

Two quieter problems matter. [Selection](../../../github/llmagent/lib/llmagent/mission_scheduler.ex#L158)
can continue past a waiting or denied transition to another enabled
transition. That is useful for independent branches. Competing methods
using the same token need explicit choice rules so a refusal cannot
silently become a fallback. Also, the current scheduler passes literal
arguments. A join will need typed references to verified artifacts and
their input revisions. A token with the word “done” is insufficient.

## Parallel execution inside a mission

Start with two independent, read-only or isolated computation branches.
Keep external writes serial until their providers can reject stale claims.
Acquire all resources for an attempt together or leave it waiting.

1. Identify each token occurrence by producing attempt, output place and
   ordinal. Equal token values can represent distinct units. The first
   binding returned by [ExCpn](../../../github/ex_cpn/lib/ex_cpn/marking.ex#L69)
   is a candidate. Recompute eligibility after each reservation.
2. In one admission decision reserve the inputs, canonical resources,
   worker slot and budget. Append intent before dispatch. A read conflicts
   with a write to the same mutable resource. Two reads can share a pinned
   revision. Include parent paths, aliases and external destinations.
3. Settle by attempt ID. On verified success consume only its reserved
   inputs, publish only its own outputs and release its claims once.
   Preserve the original binding. Recomputing it on completion could
   select someone else's token.
4. Separate resource uncertainty from worker availability. A lost reply
   can hold the output reservation while unrelated work continues. Do
   not free physical capacity merely because contact was lost. Bound
   unresolved attempts separately and keep observation capacity available.
5. Require a join to prove compatible input revisions and one result per
   required branch. Finalize once. A failed branch cannot release a
   sibling's tokens, and cancellation cannot erase an earlier effect.

For the first implementation use one serialized reducer per mission.
Parallelize the work between reservation and settlement. A shared pool
still needs atomic coordination across missions for shared resources and
budgets. Use one admission owner for the pool initially.

## Automatic plan switching

The [SMEAC example](../../../Documents/remote.vault.001/src/097%20Orders%20of%20the%20System/50%20Orders,%20Missions/example.mission-order.md)
names four methods. Listing a method does not authorize the runtime to
choose it. Preserve explicit switching by default. An issued order can
opt into specific directed edges, each with a trigger, scope, required
evidence, target plan revision, permitted destinations, cost ceiling,
cooldown, maximum uses and approval obligations.

| Observation | Proposed automatic behavior |
| --- | --- |
| Equivalent eligible provider exists before dispatch | Reselect only inside an explicitly interchangeable pool. Honor pins. |
| Required capability unavailable before any effect | Take an authorized edge after the configured stability interval and a fresh policy check. |
| Verified intermediate results | Enter only where declared facts satisfy the new method's prerequisites. Preserve unaffected work. |
| Policy denied, approval pending or withdrawn | Stop that action. Preserve the reason and any required human decision. |
| Timeout, network partition or ambiguous external result | Reconcile. Never infer absence of an effect from silence. |
| Deadline or budget exhausted | Stop ordinary work. Only separately authorized and funded containment may proceed. |

Make the decision deterministic from recorded observations, time and
policy versions. First calculate and record a recommendation with no
effect. For authorized automation, freeze new admissions in the affected
scope, settle or fence old attempts, recheck current authority and commit
the switch with a new generation. Invalidate approvals tied to changed
effects. Increment only the affected branch generation for a local
replacement. A whole-plan switch advances the plan generation.

Keep one root budget and deadline. Charge failed attempts and speculative
duplicates. Bound the total switches as well as each edge. A cooldown alone
allows endless oscillation. A successful contingency can leave the original
mission blocked.

## Distributed scheduling in two stages

**Stage one distributes execution.** Keep the ledger local to a single
coordinator. Remote workers pull authorized offers and receive the mission,
plan and branch generations, attempt ID, exact provider and contract,
input references, resource claims, deadline, remaining authority and
permitted output destination. Verify the worker's identity and permitted
data flow before sending inputs. Never assume that a local path on one
machine identifies the same object on another.

Workers persist or recover their attempt identity, acknowledge receipt,
report progress and return evidence. Duplicate delivery must retrieve the
same attempt or require reconciliation. The coordinator alone advances
the marking. Its outage pauses new admissions. Discovery heartbeats can
help route work but cannot revoke a running worker's authority.
[Coordinate](../../../github/llmagent/lib/llmagent/tool/kinds/coordinate.ex)
provides participation callbacks. It supplies no durable ownership guarantee.

**Stage two distributes authority only if coordinator downtime warrants it.**
Use a quorum-backed log or equivalent conditional transaction for ownership,
intent, reservations, budget and completion. A partition without authority
must stop new admissions. A replacement coordinator must recover outstanding
claims before scheduling. Keep recovery of committed history separate from
proof that an external effect occurred.

A resource fence is a monotonically increasing ownership number checked
by the resource at commit. The replacement owner must establish the new
fence at that boundary before relying on it. A mission generation alone
does not order writers from different missions. The current
[scoped file provider](../../../github/llmagent/lib/llmagent/tool/adapter/scoped_file.ex#L165)
uses content revisions and node-local serialization. An old writer can
still pass a revision check if the bytes have reverted. Keep a single
writer at an enforced gateway or block reassignment for such targets.
No scheduler can promise exactly-once delivery to an arbitrary destination
that lacks deduplication or a way to verify prior effects.

## Rollout and acceptance tests

| Order | Test | Pass condition |
| --- | --- | --- |
| 1. Local parallelism | Finish both branches in either order, repeat one receipt, crash between settlements. | Identical verified results, one join, one final report and no lost reservation. |
| 2. Advisory switching | Replay provider churn, denial, cancellation, stale evidence and an exhausted budget. | Same recommendation and reasons every time. No dispatch from replay. |
| 3. Delegated switching | Withdraw the renderer before dispatch, then repeat after a possible effect. | Only the authorized pre-effect case switches automatically. The other reconciles. |
| 4. Remote execution | Disconnect a worker, restart the coordinator and deliver a late result twice. | One accepted artifact, no repeated external effect, outstanding obligations visible. |
| 5. Coordinator failover | Partition coordinators and resume an old writer after takeover. | Only the authorized side admits work. The destination rejects stale commits or takeover stays blocked. |

## Local execution probe

I ran this in memory against ExCpn f65041e. The first two printed lists
were `["right"]` and `["left"]`. Either isolated snapshot loses the
other branch. Applying both changes in either order yielded `["join"]`.
The final assertion shows that firing a stale binding twice can create a
second output. The caller must enforce reservation and settlement rules.
The existing serialized scheduler does not run these concurrent paths.

```elixir
alias ExCpn.Marking, as: M
{:ok, net} = ExCpn.parse("""
cpn-spec 1.0
place a -type m:job
place b -type m:job
place x -type m:job
place y -type m:job
place done -type m:job
init a {rev 1}
init b {rev 1}
transition left {
  in {a u}
  out {x $u}
}
transition right {
  in {b v}
  out {y $v}
}
transition join {
  in {x u} {y v}
  guard {local {$u(rev) == $v(rev)}}
  out {done $u}
}
""")
{:ok, _} = ExCpn.validate(net)
m = M.initial(net)
[l, r] = M.enabled(net, m)
fire = fn state, {t, b} -> M.fire(t, state, b) end
left = fire.(m, l)
right = fire.(m, r)
both = fire.(left, r)
^both = fire.(right, l)
for state <- [left, right, both] do
  IO.inspect(for {t, _} <- M.enabled(net, state), do: t.name)
end
# A stale binding is not a reservation.
2 = length(fire.(left, l)["x"])
```

This review exercised token semantics only. Distributed failure handling,
automatic switching and concurrent mission execution remain unimplemented.
