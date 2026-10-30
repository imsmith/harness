# Project room

## Inputs

The user's deliverable, source paths, sensitivity boundaries, and known source
authority. Reuse information already supplied. Ask only for missing information
that prevents useful work. Select a unique run ID before producing artifacts.

## Process

1. Follow `01-inventory/CONTEXT.md` to identify sources and their provenance.
2. Follow `02-reconcile/CONTEXT.md` to expose duplicates, conflicts, and gaps.
3. Follow `03-brief/CONTEXT.md` to prepare an inspectable working brief.

Canonical outputs live in `workspaces/runs/project-room/<run-id>/` relative to
the collection root. Each stage writes its own subdirectory there.

## Outputs

An inventory, a reconciliation record, and a working brief. Stop before
drafting the final deliverable. Ask the user to resolve material ambiguities
and correct the brief before a separately requested drafting phase.

This workflow distills `../../provenance/tracked/project-room.md`. Preserve originals;
reference them in place unless the user requests a source snapshot. Do not
copy sensitive content into summaries beyond the supplied scope.
