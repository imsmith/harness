# Workspaces

Each workflow has a `CONTEXT.md` with explicit inputs, process, and outputs.
Numbered stages express sequencing only where the workflow needs it.
Reference resources are shared by path rather than copied into each run.

`project-room/` prepares a source collection for review before drafting.
Its runs belong in `runs/project-room/<run-id>/`, outside version control.
Choose a new run ID for each execution and preserve user-edited outputs.

Do not treat output from an earlier run as authoritative style or policy.
Load shared context and reference material for those constraints. Artifacts
from a previous stage are input data for the next stage.
