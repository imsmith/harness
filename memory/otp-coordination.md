# What OTP already supplies for mission coordination

24 December 2026 · Comn 5b66b67 · LLMAgent 34587ad · OTP 29

**Use OTP for process observation and membership, Comn for portable causal
evidence, and LLMAgent for the decision to commit work.** Keep one admission
authority for now. The destination must still reject an obsolete writer
or the scheduler must leave the resource reserved until the outcome is known.

The [parallel mission review](parallel-missions.md) identified three decisions
that need different evidence. Can two branches progress independently?
Has an attempt been settled already? May another worker commit to the same
resource? A clock helps explain the first. The second needs durable attempt
identity. The third needs enforceable ownership.

## OTP inventory

| Mechanism | Reuse | Boundary |
| --- | --- | --- |
| [Process monitors](https://www.erlang.org/doc/apps/erts/erlang.html#monitor/2) and [node monitoring](https://www.erlang.org/doc/apps/kernel/net_kernel.html#monitor_nodes/2) | Observe worker exits, connection loss and reconnection. Wake the owner to reconcile. | A disconnected worker may still run. Even a known exit leaves prior effects possible. |
| [Process groups](https://www.erlang.org/doc/apps/kernel/pg.html) | Discover potential workers by capability or zone. Recheck current ads and policy before dispatch. | Membership converges eventually. Two observers can see different candidates. |
| [Global names and locks](https://www.erlang.org/doc/apps/kernel/global.html) | Locate a coordinator and serialize cooperative callers in a connected group. | OTP can disconnect nodes to avoid overlapping partitions. Separate groups can still exist. A lock cannot revoke a command already delivered to a device. |
| [Sequential tracing](https://www.erlang.org/doc/apps/kernel/seq_trace.html) | Follow a transfer through local and remote processes. Correlate trace output with an attempt ID. | Token counters advance on sends and absorb observed counters. They can overflow or reset. Trace recording is optional. |
| [Erlang time and unique integers](https://www.erlang.org/doc/apps/erts/erlang.html#unique_integer/1) | Measure elapsed time locally and order locally generated values within one VM lifetime. | Independent instances have no shared counter. Keep wall deadlines and local timeout calculations separate. |
| [Mnesia](https://www.erlang.org/doc/apps/mnesia/mnesia.html) | Candidate for a transactional admission ledger across a small, controlled replica set. Atomically check the expected generation, reserve resources, charge budget and record intent. | Majority checking defaults off and covers non-dirty updates when enabled. It does not guarantee freshness of arbitrary local reads, fence an external destination or make an external operation transactional. |
| [Disk log](https://www.erlang.org/doc/apps/kernel/disk_log.html) | Local log storage with explicit synchronization if a different journal backend becomes necessary. | Provides no cross-node admission decision. The current scheduler already persists its own local checkpoints. |
| [Peer runtimes](https://www.erlang.org/doc/apps/stdlib/peer.html) | Exercise the same message values in separate BEAM instances under test control. | Standard I/O transport tests serialization and process isolation. It cannot establish partition safety. |

### The Lamport implementation in Mnesia

The installed OTP 29.1.2 [transaction manager](../../../.asdf/installs/erlang/29.1.2/lib/mnesia-4.27.1/src/mnesia_tm.erl#L424)
explicitly calls the [transaction serial synchronizer](../../../.asdf/installs/erlang/29.1.2/lib/mnesia-4.27.1/src/mnesia_recover.erl#L602).
It advances beyond a greater remote serial and otherwise leaves the local
value alone. Local transaction allocation increments the counter separately.
This is internal transaction bookkeeping. Calling it for application events
would couple mission history to database recovery. Comn uses its own
explicit receive rule, advancing beyond both counters for each receipt.

## What Comn should own

The local copy of [Lamport's 1978 paper](../../../Calibre%20Library/Leslie%20Lamport/Time,%20clocks,%20and%20the%20ordering%20of%20events%20in%20a%20distributed%20system%20%28281%29/Time,%20clocks,%20and%20the%20ordering%20of%20events%20i%20-%20Leslie%20Lamport.pdf)
gives the key implication. Causal precedence entails increasing logical
time. Its converse does not hold. The new
[Comn.LogicalClock](../../../github/comn/lib/comn/logical_clock.ex) provides
both a scalar display order and vector comparison. The
[guide](../../../github/comn/guides/logical-clocks.md) gives the handoff API.

- Use a bounded domain such as a mission ID. Give each sequential writer
  a unique actor incarnation. Reuse a clock after restart only with the
  latest durable value and exclusive control of that actor.
- Carry stamps in [event metadata](../../../github/comn/lib/comn/events/event_struct.ex)
  and explicitly propagate them over every relevant communication path.
  [Context](../../../github/comn/lib/comn/contexts/context_struct.ex) can carry
  a parent observation. Two children must never tick copies as the same actor.
- Keep event IDs for deduplication, explicit parent references for explanations
  and ledger order for replay. Comparing vectors reveals recorded causal
  history. Concurrent events can still compete for the same resource.
- [Presence](../../../github/comn/lib/comn/presence.ex) currently tracks local
  actors. [Queues](../../../github/comn/lib/comn/repo/queue.ex) can redeliver a
  wakeup. [Streams](../../../github/comn/lib/comn/repo/stream.ex) can carry
  replayable observations. None of these makes a redelivered write safe.

## What LLMAgent should consume

Proposed opt-in integration with [MissionRecord](../../../github/llmagent/lib/llmagent/mission_record.ex)
and [MissionScheduler](../../../github/llmagent/lib/llmagent/mission_scheduler.ex).
The current scheduler still takes its lock on one node. Its procedures and
[dependency pin](../../../github/llmagent/mix.lock) remain unchanged.

1. Persist a new owner stamp with intent, attempt ID, generation, input
   revisions and expected effect before handing it to a worker.
2. Authenticate the worker and the assignment. The worker observes the
   dispatch stamp and ticks for its report. Send evidence references and
   the attempt identity with that report.
3. At receipt validate scope, actor, domain, generation and attempt.
   Deduplicate repeated reports by identity. Observe the worker stamp and
   commit the resulting owner clock and disposition together. A valid late
   report can add evidence without advancing a superseded plan.
4. On restart restore the committed stamp. Replaying history must neither
   tick the clock nor run a tool. A lost reply still needs observation of
   the destination. A larger timestamp cannot settle uncertainty.

The heading executor validates event fields against an allowlist. Adding
a field there requires an explicit versioning decision. The generic
mission record can already round-trip the stamp. A single mission domain
does not order competing missions writing to one target. Use a separate
resource generation checked at commit.

## Evidence and next decision

The [tests](../../../github/comn/test/logical_clock_test.exs) cover independent
branches, unequal branch lengths, both join orders, ties, delayed messages,
invalid domains, stale restoration and a separate BEAM peer. Both join
orders produced the same vector and different scalar times.

A separate isolated probe loaded LLMAgent's order and record modules into
the Comn test environment. The owner sent one assignment, a second local
BEAM received it and sent a reply, and the owner observed the reply. The
final counter was 4 with two events per actor. A JSON round trip through
the generic mission record preserved the exact stamp. No running
LLMAgent installation was changed.

**Replicated admission and recovery.** Following the
[July Mnesia note](../../../Documents/remote.vault.001/src/000%20Zettelkasten/20260716120827%20Mnesia%20for%20Core%20Symbolic%20State.md),
the [three-replica experiment](../../../github/llmagent/experiments/mnesia/README.md)
used one majority-enabled table with disk copies on three local BEAM peers.
Each of 20 races admitted one claimant. The isolated peer could neither
claim nor settle. The surviving pair retained the outstanding intent and
blocked redispatch. Reservations survived a clean cold restart and a
separate abrupt owner halt.

After reconnection, the isolated peer reported an inconsistent database.
Both table readiness and a successful transactional read still allowed
stale state. Restarting Mnesia on that peer caught it up in this controlled
case, where the committed history was known. Quarantine inconsistent peers
until authority and outstanding work are verified. Require a conditional
majority commit for admission. Keep external calls outside transactions.
A simulated destination separately rejected an obsolete writer after the
new epoch was installed.

Keep the file scheduler as the default. Before adopting an opt-in Mnesia
backend, test interrupted commits and acknowledgments, asymmetric partitions,
minority-first startup and recovery of a real destination that enforces epochs.
