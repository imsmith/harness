---
name: instruction-maintenance
description: Place a fact, preference or correction in the right scope.
---

# Maintain shared instructions

1. Identify who should see the rule and when. Put a project constraint in its project, a host-specific capability in the native entry, and conditional guidance in a task procedure.
2. Route machine facts to `context/environment.md`, standing preferences to `context/preferences.md`, and incident-driven corrections to `context/corrections.md`. Record the incident, origin and review date. Mark uncertainty explicitly.
3. For a procedure, name a task that should trigger it and a similar one that should not. Test both against its description. Keep source references and avoid copying a second authoritative version.
4. Treat a review date as a prompt to check evidence. Flag obsolete or conflicting instructions for the owner. Preserve them pending a decision.
5. Run `./harness validate` and `./harness diff` from the collection root. Verify the applicable native entry after an authorized sync.

Derived from [recommendation entries 2, 21, 76, 103, 117, 139](../../memory/skill-recommendations.md).
