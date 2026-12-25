# Scheduling missions under policy

Design review · 24 December 2026 · LLMAgent 5aba7b1, ExCpn f65041e, Comn 0df35e1, Anemos 18a2428

**Make the scheduler responsible for choosing the next authorized attempt.**
The order fixes the outcome, the plans describe approved ways to reach it,
and the record says what happened. A decision can also be to wait, reconcile,
ask for a decision, or stop. Those outcomes should be as explicit as dispatch.

## What the existing pieces already do

Ian's [May orchestration discussion](../../../github/llmagent/arch/2026-05-19-orchestration-and-the-role-of-llms.md#L206)
makes decomposition and scheduling independent of who performs the work.
The [PRD](../../../github/llmagent/arch/prd.md#L41) already chooses coloured
Petri nets for plans. The [mission order example](../../../Documents/remote.vault.001/src/097%20Orders%20of%20the%20System/50%20Orders,%20Missions/example.mission-order.md)
puts four methods under one success condition, confirmer and finalizer.
That combination gives us a concrete boundary for each component.

| Component | Reuse | Still owed |
| --- | --- | --- |
| [ExCpn.Marking](../../../github/ex_cpn/lib/ex_cpn/marking.ex) | Enabled transitions, token bindings, priorities and firing | Reserve inputs until an attempt settles. Prevent two concurrent consumers from spending the same token. |
| [ExCpn.Instance](../../../github/ex_cpn/README.md#running-a-net) | One supervised net with one in-flight action and a journal callback | Host recovery. A failed instance preserves the marking even when an external effect occurred. |
| [Anemos scheduler](../../../github/anemos/lib/anemos/runtime/scheduler.ex) | Timers and bounded wakeups | Mission readiness, competing orders and ownership |
| [Comn queue](../../../github/comn/lib/comn/repo/queue.ex) | Distribute a request to reconsider a mission | Reload the record on redelivery. A returned queue item must never by itself repeat an effect. |
| [MissionOrder](../../../github/llmagent/lib/llmagent/mission_order.ex) and [MissionRecord](../../../github/llmagent/lib/llmagent/mission_record.ex) | Issued instructions, versioned events, order fingerprint | Versioned plan references, cross-mission reservations and reusable persistence. Today the heading executor owns storage and replay. |
| [Dispatcher](../../../github/llmagent/lib/llmagent/tool/dispatcher.ex) | Final policy and provider checks | Reacquire current authority after waits and bind approval to the exact attempted effect. |

The [dispatch action model](../../../github/llmagent/arch/action-models/dispatch-under-policy.cpn.tcl)
has several competing outgoing transitions with explanatory labels and no
guards. Running it literally would let token availability decide between
resolution and refusal. Give each such choice a tested guard or an explicit
decision token before treating a descriptive net as executable.

## Scheduling contract

Start with a pure decision over a fixed snapshot. Inputs include the order
revision, selected plan revision, marking, recorded obligations, authoritative
policy versions, current provider ads, budgets, reservations and explicit
time. Return a decision with the evidence used and a reason for each excluded
candidate. Only a trusted host commits the decision and invokes the effect.

1. **Recover first.** Outstanding intent suppresses any competing writer.
   Reconcile with current read authority. Cancellation or expiry stops new
   work while preserving the obligation to account for existing effects.
2. **Find enabled work.** Require the right input tokens, mission and
   generation, satisfied guards and a supported contract. A quiet net may
   be waiting for input, deadlocked or finished. Only verified acceptance
   and the required finalization close the mission.
3. **Intersect authority and capability.** Compute eligible bindings as
   described below. Keep a human approval wait distinct from unavailability.
   Neither waiting nor a denied action authorizes plan switching.
4. **Allocate fairly.** Initially allow one attempt per mission, many
   independent missions per node, and one writer per resource. Within a
   priority class use round-robin across missions, then net priority and
   stable provider ID to break ties after ranking. Age ordinary queued work
   to prevent starvation. Charge each attempt to its root budget.
5. **Commit before dispatch.** Serialize admission through one local owner.
   Compare the recorded generation, reserve tokens, resource and budget,
   and persist the exact intended effect before releasing a worker.
   Rebuild reservations from outstanding records before accepting new work
   after restart. A stale worker must be fenced at the effect boundary.
   Where a provider cannot enforce ownership, block reassignment until the
   previous attempt settles. A lease timeout alone proves nothing.
6. **Observe and advance.** Record receipts and independent verification
   separately. Consume reserved tokens and produce outputs once by attempt
   ID. Account for a late receipt even when its worker lost ownership.
   Track finalization as its own effect if it can change external state.

ExCpn's token collections are multisets. Preserve multiplicity when
allocating resources. Set membership answers whether a binding is allowed.
It cannot tell whether two tasks can spend the same unit of capacity.

## Alternative plans under one order

The following switch rules are proposed interpretations of the four slots
in the example. Each entry needs a stable ID, revision, entry conditions,
required capabilities, input and output facts, costs, approval obligations
and named switch points. Pin that manifest in the issued order. Preserve
the current single-plan format as a singleton. The heading executor
currently rejects extra plan fields, so introduce a versioned profile.

| Slot | Example for a local document proof | Entry condition |
| --- | --- | --- |
| Primary | Render locally and independently check pages | Required input, renderer and verifier available |
| Secondary | Operator runs an approved local rendering procedure | Automation unavailable before effect, authorized operator accepts assignment |
| Alternative | Produce the same proof through another approved conversion path | Compatible inputs, same acceptance checks, allowed data destinations and sufficient budget |
| Contingency | Preserve the source and partial evidence, notify the designated operator if authorized | No safe completion route or unresolved effect. Record a blocked mission unless the order explicitly defines another acceptable outcome. |

A **provider change** keeps the plan and contract. A **retry** makes
another attempt at the same step and requires evidence that repetition
is safe. A **plan change** replaces the remaining method. Record the old
and new plan revisions, trigger, evidence carried forward, invalidated
approvals, remaining budget and decision maker. Start the new plan only
at an explicit entry point whose preconditions are proven. Carry forward
verified facts with their source revisions. Never copy an unrelated net's
marking or reset the deadline.

On a lost rendering reply, inspect the expected output first. If it exists
and verifies, proceed to finalization. If the effect remains unknown,
preserve evidence and seek a decision. A denied remote transfer excludes
every route requiring that transfer. A refused publication cannot become
permitted by relabeling it as a manual contingency.

## Where set operations help

The [July set algebra note](../../../Documents/remote.vault.001/src/000%20Zettelkasten/20260715150206%20Bytecode%20ISA%20for%20Graph%20Operations%20BFS,%20Pattern%20Matching,%20and%20Set%20Algebra.md)
suggests inspectable set operations. Apply them to concrete candidates.
Keep symbolic rules for future providers. Literal string intersection
would miss the overlap of `resource.*` and `resource.fs.file`.

For one snapshot, let U contain whole candidate bindings. Each binding
identifies a task, performer, provider revision, coordinate, kind, action,
target, proposed effect and data destination. Never combine the action
from one allowed binding with the destination from another.

| Operation | Scheduler question |
| --- | --- |
| Union | Which bindings match any grant within one authority? Which denials apply across all authorities? |
| Intersection | Which bindings satisfy every applicable grant, capability, fidelity, provenance and scope predicate? |
| Difference | Which candidates did a denial, expiry or other constraint remove? |
| Subset | Would the child gain any effective permission? Require the child-minus-parent set to be empty. |
| Disjointness | Do these attempts compete for exclusive resources? Also check read/write conflicts and capacity. |
| Symmetric difference | What changed between the approval snapshot and now? Show additions and removals separately. |

For each authority i, Aᵢ is the union of matching allow rules, Dᵢ the
matching denials and Tᵢ the bindings meeting its trust requirements.
An empty allow set grants nothing. An absent optional constraint leaves
the applicable universe unchanged.

```text
permitted = (U ∩ capability ∩ scope ∩ ⋂ᵢ (Aᵢ ∩ Tᵢ)) ∖ ⋃ᵢ Dᵢ
ready     = {b ∈ permitted | outstanding_approvals(b) = ∅ and resources_fit(b)}
waiting   = permitted ∖ ready
```

Retain the actual approval obligations per binding, including issuer,
effect, expiry and policy version. Two distinct authorities can require
two decisions. A single Boolean can indicate a wait but cannot discharge
both obligations. Rank only semantically interchangeable candidates under
the order's rules. Never silently switch away from a chosen provider to
avoid an approval. A finite subset check describes this snapshot only.
Reevaluate symbolic policies whenever providers or authority change.

## Findings from the current implementation

- [Policy.intersect/2](../../../github/llmagent/lib/llmagent/tool/policy.ex)
  already intersects wildcard regions and kind/action lists, combines
  denials and approval rules and tightens fidelity and provenance. In an
  isolated probe, both parenthesizations agreed with direct conjunction
  and approval disjunction across 10,290 cases. This is sample evidence,
  not a proof of equivalence for every input.
- [Discovery.for_action/3](../../../github/llmagent/lib/llmagent/tools/discovery.ex)
  selects a ranked candidate before Dispatcher tests policy. With two
  synthetic file readers, the higher-ranked Comn ad failed provenance,
  the native ad passed, and coordinate dispatch returned forbidden.
  No file was read. For an unbound task, evaluate all compatible candidates
  against policy before selection. For a pinned task, refuse and explain.
- The [policy schema](../../../github/llmagent/arch/data-models/llmagent-policy.yang)
  says empty kind/action lists mean any. Runtime uses `:any` for that and
  `[]` for none. The schema also keys rules by coordinate alone. Two
  rules on one coordinate allowing only query/read and action/write
  cannot collapse into independent lists without adding query/write and
  action/read. Give rules distinct IDs, encode wildcard explicitly and
  test round trips by comparing decisions. Reject ambiguous legacy values.
- The current policy has no target or destination predicate. The
  [heading executor](../../../github/llmagent/lib/llmagent/heading_mission.ex)
  enforces a particular target separately. Bind those checks to each
  candidate and repeat them at dispatch. Keep live revocation and identity
  outside the order. A freshly issued order is never a grant.

## Recommended implementation order

1. Align schema and runtime semantics, then add an explainable candidate
   query with permitted, waiting and excluded results. Test the two-reader
   case, pinned refusal, correlated rule pairs and a newly registered ad.
2. Implement one guarded plan using pure marking decisions. Inject a crash
   between intent and receipt, duplicate the wakeup and restart. Require
   one accounted effect and no automatic second write.
3. Add a second mission competing for the same output and a second plan
   with a different method. Switch before any effect, after a verified
   intermediate result and after an uncertain effect. Only the first two
   may proceed when their preconditions are met.
4. Add bounded parallelism within one mission after token reservation,
   cancellation, revocation and recovery pass those tests.

## Reproducing the decision probe

The following temporary ExUnit test ran in an isolated export with
discovery adapters disabled. It resets the test registry. Run it alone
in a disposable VM. It changes provenance labels for the fixture only.

```elixir
defmodule ProbeTest do
  use ExUnit.Case
  alias LLMAgent.{Tool.Policy, Tool.Dispatcher, Tools.Discovery, ToolQuery}

  test "selection" do
    Discovery.reset!()
    [a, b] = LLMAgent.Tool.Adapter.ScopedFile.ads(System.tmp_dir!())
    a = put_in(a.provenance.source, "untrusted")
    b = put_in(b.provenance.source, "permitted")
    for ad <- [a, b], do: Discovery.register(ad)
    p = %Policy{allow: [a.coordinate], provenance: %{source: ["permitted"], signed: false}}
    {:ok, ads} = Discovery.find_all(ToolQuery.new(%{coordinate: a.coordinate, action: "read"}))
    IO.inspect(Enum.map(ads, &{&1.id, Policy.decide(p, &1, :query, "read")}))

    assert {:error, :forbidden, :provenance} =
             Dispatcher.query(a.coordinate, "read", %{}, policy: p)

    assert :ok = Policy.decide(p, b, :query, "read")

    policies = [
      %Policy{},
      p,
      %Policy{allow: ["*"]},
      %Policy{allow: ["resource.*"], deny: ["resource.other"]},
      %Policy{
        allow: [%{coordinate: "resource.fs.*", kinds: [:query], actions: ["read"]}],
        require_approval: ["resource.*"]
      },
      %Policy{allow: ["resource.fs.file.*"], provenance: %{source: ["untrusted"], signed: false}},
      %Policy{allow: ["resource.fs.file"], fidelity_min: :authoritative}
    ]

    for x <- policies,
        y <- policies,
        z <- policies,
        ad <- [a, b],
        c <- [
          "resource.fs.file",
          "resource.fs.file.child",
          "resource.fs",
          "resource.other",
          "function.any"
        ],
        {k, v} <- [query: "read", action: "write", query: "write"] do
      ad = %{ad | coordinate: c}
      allowed = fn q -> Policy.decide(q, ad, k, v) == :ok end
      needs = fn q -> Policy.requires_approval?(q, ad, k, v) end

      for q <- [
            Policy.intersect(x, Policy.intersect(y, z)),
            Policy.intersect(Policy.intersect(x, y), z)
          ] do
        assert allowed.(q) == Enum.all?([x, y, z], allowed)
        assert needs.(q) == Enum.any?([x, y, z], needs)
      end
    end
  end
end
```
