# What survives closing the client?

This follows the [original job review](harness-gap-review.md) and tests one
actual assignment. Inspect the five harness entries and shared skills, keep
a local report and make it available to a later client. Change no settings.

## Run the audit

From the checkout, as the same operating system user in each terminal:

```bash
./harness job submit audit
```

Save the printed ID or rediscover it in a second shell. Substitute that
ID for ID below.

```bash
./harness jobs
./harness job status ID
./harness job results ID
```

The ID means the user service accepted the launch. The first checkpoint
can take a moment to appear. An accepted mission means the report contains
all five entries and passed read-back. It can still report configuration
drift. Results checks the recorded digest before printing. A mismatch
fails the command. For an interrupted job inspect the last recorded state
and the user journal with `journalctl --user -u harness-ID`. The audit
only reads configuration, so a fresh submission is safe. The previous
record stays available. No command retries the old intent.

## What actually runs

1. The [Tcl CLI](../tools/harness.tcl) requests one transient systemd user
   service. Its job ID is the mission ID. Each service owns a private
   `state/jobs/ID/` directory and one file ledger. No shared writer or
   separate job database is needed.
2. The [worker](../tools/mission.exs) submits a fixed five-section order
   to LLMAgent.MissionScheduler. ExCpn enables a single transition.
   Discovery registers only the local audit provider. Selection pins the
   provider and checks a policy limited to its coordinate.
3. The provider runs the existing status and drift checks. The host writes
   the report once, reads it back and records its SHA-256 digest as the
   evidence for acceptance. A later process uses scheduler replay to read
   the checkpoint. The digest detects accidental changes. Protect the
   ledger and report together from unauthorized writes.
4. The worker exits. systemd collects its unit. There is no installation,
   periodic polling, model request or always-running agent. The worker has
   a two-minute limit. The report persists across closing the client.
   A user service may stop at logout. No login or boot settings change.

Use the default native paths under the same home as the user service.
This requires an available systemd user manager and the trusted Elixir
environment described in [the tools guide](../tools/CONTEXT.md#configuration-review).
The installed test build predates the current scheduler. The bridge compiles
the four scheduler sources in memory and uses the compiled dependencies.
The full LLMAgent application and its live event log stay closed.

## Integration review

| Existing component | Actual connection | Boundary |
| --- | --- | --- |
| Harness | The same CLI can submit and inspect the audit from any client with local shell access. | The four Markdown agent descriptions are reference material. No evidence of automatic conversion to running agents. |
| Comn | Its file repository reads JSON inputs for the existing config commands. LLMAgent also uses Comn as a dependency. | The pinned dependency predates Comn.Execution. The audit uses the scheduler's compatibility path. |
| LLMAgent | The scheduler, policy, discovery and dispatcher run in the audit worker. AgentSupervisor separately runs concurrent agents and the agent tool supports one level of children. | Application startup starts a root agent and tuple space. It does not drive pending mission ticks or reconstruct a team from these Markdown files. |
| ExCpn | Provides marking, enabling and firing inside the scheduler. | It does not own a resident worker or restart jobs. |
| Anemos | Its runtime has timers and LLMAgent.Anemos can expose discovered providers as verbs to a running rules runtime. | No timer is required for this one-time submission. Starting a timer alone does not persist a mission or resume an interrupted provider call. |

These boundaries were checked against local Comn `70034e5`, LLMAgent
`9a4cab0`, Anemos `18a2428` and ExCpn `f65041e`. The working example
exercises a deterministic worker. Persistent team membership, shared
conversation context, arbitrary natural-language assignments, durable
recurring schedules and automatic restart after reboot remain unverified
or unconnected. A mission ledger records progress. Something still has to
start the next worker.
