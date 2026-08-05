# Agent execution broker — design note

**Date:** 2026-08-05
**Status:** design, not implemented
**Related:** `credentials-broker-spec.md` (same shape, different resource)

## Position

An agent has two layers of existence.

The first is inside the harness: `LLMAgent.Tool.Policy`, allow-lists, fidelity
gates, blast-radius classification, approval hooks. This layer is good at
expressing **intent** — which capabilities a task should touch — and it is
where a confused agent gets a legible refusal instead of an opaque failure.

The second is the system. "Is this principal permitted to execute this command"
is a kernel question, and the answer to it is a fact rather than a prediction.
Everything in the first layer is derived from reading source text; it catches
mistakes. Only the second layer stops anything.

The consequence is a reallocation of effort, not just an addition of a layer:

- `blast_radius` and `:extraction` become **ranking metadata** for a planner,
  not authorization inputs. Their known holes (see llmagent `ISSUES.md`:
  wrapper laundering, `strip_noise` desync) become quality defects rather than
  vulnerabilities.
- `Policy` keeps the job it is actually good at — scoping intent by coordinate,
  kind and action — and stops being asked to carry safety it structurally
  cannot see.
- This also dissolves the discovery/configuration tension: discovery wants new
  tools to appear without config, while a coordinate allow-list wants config per
  tool. With system enforcement, **configuration is per tier, not per tool**. A
  new script in `~/bin` is bounded by the uid that runs it whether or not
  anything has classified it.

## Shape

One broker daemon per group. The BEAM does not spawn agent workloads directly;
it asks a broker to, and talks to the result over a bidirectional conduit.

**Why per-group rather than one broker with a group parameter:** a daemon that
*runs as* the tier it serves has the boundary enforced by its own process
identity. A single broker taking "which group" as a request field makes that
check application logic, and a parsing bug becomes a tier escape. N daemons
cannot reach each other's tiers because they hold no privilege to do so.

Two variants, in build order:

**(a) Unprivileged, per-tier identity.** The daemon runs as a dedicated uid
(`l0-agent`) in the tier group and forks children as itself. Requires no
capabilities at all. Identity is per-tier: `agent 123abc` is not a distinct
principal, its tier is.

**(b) Privileged, per-agent identity.** The daemon holds `CAP_SETUID`/
`CAP_SETGID` and transitions to a per-agent uid allocated from a tier range.
Gives isolation *between* agents and clean audit attribution, at the cost of a
privileged component and uid lifecycle management.

Start at (a). Design the protocol so (b) is a drop-in: the request carries an
`agent_id` from day one even while the daemon ignores it for uid purposes, so
the audit join exists before it is needed.

## Startup: don't build a start protocol

Use systemd socket activation. The socket path is the API; the first connect
starts the unit; systemd owns restart and idle timeout. This removes "ask the
daemon to start" as a step and needs no privilege to trigger.

```text
agent-broker@.socket   ListenStream=%t/agent-broker/%i.sock
agent-broker@.service  User=%i-agent  Group=%i-agents
```

`systemctl --user enable agent-broker@l0.socket` and the BEAM simply connects.

## Conduit

Erlang cannot receive file descriptors over `SCM_RIGHTS` without a port program
or NIF, so passing the child's pipes back to the BEAM directly is off the table
for a first cut.

**The broker proxies bytes.** One unix domain socket per exec, or one multiplexed
socket with a stream id. Costs a copy; avoids native code entirely; and puts the
output cap and timeout in the process that actually owns the child, which is
where they belong.

`:gen_tcp` / `:socket` speak `{:local, path}` natively — no dependency needed.

Framing: length-prefixed frames, control payloads as EDN maps. This mirrors the
existing discovery wire protocol (`LLMAgent.Discovery.Wire`), so there is one
serialization idiom in the system rather than two.

```text
-> {:exec :agent-id "123abc" :argv [...] :cwd "..." :env {...} :timeout-ms 30000}
<- {:started :os-pid 12345}
<- {:data :stream :stdout :bytes <frame>}
<- {:exit :status 0 :duration-ms 412}
```

## What moves, and what does not

`LLMAgent.Tool.Adapter.Exec` currently owns spawn, total-wall-clock timeout,
SIGTERM/grace/SIGKILL reaping (`LLMAgent.OSProcess`), and the 256 KB output cap.
**All of that relocates to the broker** — it owns the process, so it must own the
lifecycle, or there are two reapers racing.

The adapter becomes a client of the broker. Keep the in-VM path for development
and as a fallback so the two can be compared; select by transport rather than by
forking the adapter.

What stays in the BEAM: coordinate resolution, `Policy`, the agent identity
stamped on tool events, and the refusal guards as fast-fail hygiene (a refusal
with a reason is more useful to a model than `EACCES` surfacing from inside
someone's shell script).

## Grant model

Groups are enough to start, and they carry the two cases that matter, though
differently:

- **Execute permission is a group concept.** `chown imsmith:l0-privileged` plus
  mode `0750` means an agent uid outside that group cannot exec the file at all.
  This is the answer to the wrapper-laundering scenario: even if a classifier is
  fooled and `Policy` is over-broad, the kernel refuses the exec.
- **Write permission needs ACLs**, since default-deny falls out of ownership but
  grants do not: `setfacl -m g:l0-agents:rwx` on the trees agents may touch.
- **Network is not expressible in POSIX.** A tier that should not reach the
  network needs a netns.

The destination is groups + sudo + SELinux + capabilities + cgroups + namespaces
+ eBPF. The important property is that **the architecture does not change** as
those are added — every one of them attaches at the broker's exec site (cgroup
at fork, capability drop before exec, `setexeccon` for the SELinux transition,
seccomp/eBPF filter installed on the child). Starting with groups does not paint
anything into a corner.

## Known obstacles

**CIFS.** `~` is a CIFS mount on this host. POSIX ACLs and uid mapping over CIFS
are unreliable to wrong depending on mount options, and the data most worth
protecting lives there. Agent-writable trees probably have to be local ZFS
regardless of anything else.

**Reversibility.** Containment bounds blast radius; it does not prevent
authorized destruction. An agent legitimately granted a tree can still destroy
that tree. If agent-writable trees are ZFS datasets on frequent snapshots, then
`reversible :unknown` — a question static reading can never answer — becomes an
operational fact: reversible to the last snapshot.

**Ambient environment.** Tools assume `$HOME`, XDG dirs, `ssh-agent`, `gpg-agent`.
Running as another uid breaks all of it. This is where this design and
`credentials-broker-spec.md` meet: the credentials broker is how an agent uid
gets a credential without owning the user's agent sockets.

**Audit join.** The broker is the only component that knows both the `agent_id`
the harness stamps on tool events and the uid the kernel audits. If that pairing
is not recorded at spawn, there are two audit trails that cannot be correlated
afterwards.

## Smallest viable first step

Not a program — a weekend:

1. One socket-activated user unit running as an unprivileged `l0-agent` uid.
2. Protocol above, byte-proxied, timeout and output cap enforced in the broker.
3. `~/bin` readable and executable by that uid, not writable; one scratch
   directory writable.
4. `LLMAgent.Tool.Adapter.Exec` gains a broker transport alongside its in-VM
   path.
5. Move one real tool through it end to end.

That tests the model — identity, conduit, lifecycle ownership — without building
uid allocation, SELinux policy, or eBPF.

## Open questions

- Per-agent uid allocation (variant b): static range, `DynamicUser=yes`, or
  allocated by the broker? `DynamicUser` complicates persistent file ownership.
- One socket per exec vs multiplexed with stream ids. Multiplexing is fewer fds
  and more protocol.
- Does the broker enforce an argv allow-list of its own, or is exec permission
  purely a filesystem-mode question? The latter is simpler and harder to get
  wrong.
