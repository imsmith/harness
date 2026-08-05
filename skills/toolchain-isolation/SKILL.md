---
name: toolchain-isolation
description: Use before installing any language dependency, SDK, compiler, or CLI tool, and before running a project build — specifically when the language is anything other than Erlang/Elixir or Tcl (Python, Node, Rust, Java, Ruby, Go toolchain installs), or when a build fails on a toolchain or dependency version mismatch. Covers distrobox containers and project-provided build environments.
---

# Toolchain Isolation

*correction · origin undated, recorded 2026-07-28 · review 2026-10-28*

Two rules, same principle: the host stays clean, and the project's own
environment is authoritative.

## Installing dependencies and tools

For **any language other than Erlang/Elixir or Tcl**, do not install onto the
host. Create a distrobox container with the appropriate environment and run
there.

```bash
distrobox create --name py-work --image docker.io/library/debian:trixie
distrobox enter py-work
```

Erlang/Elixir and Tcl are installed on the host deliberately. Everything else —
Python, Node, Rust, Java — goes in a box. This avoids conflicts between language
environments and keeps the host reproducible.

## Use the project's build environment

When a project ships a build environment, **use it**. Check before running any
build locally:

```bash
ls -d .devcontainer distrobox.ini Vagrantfile flake.nix shell.nix 2>/dev/null
```

Do **not** attempt to fix a toolchain mismatch on the host — wrong Go version,
missing deps, mismatched OTP release. That is the symptom of having skipped the
project environment, not a problem to solve where you are standing.

## Why this is a correction, not a preference

It is dated because it came from repeated host contamination. At the
2026-10-28 review: delete it, then see what breaks.
