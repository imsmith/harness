---
name: code-review
description: Review a change or evaluate reviewer feedback.
---

# Review a change

1. Establish the intended behavior, base revision and affected callers. Include untracked files and local edits when reviewing a working tree.
2. Trace changed inputs through authorization, effects, error handling and recovery. Check compatibility with existing state and whether tests would detect a regression.
3. For each finding give severity, location, triggering input, consequence and a minimal reproduction or reasoned trace. Separate pre-existing defects from introduced ones. Ask what can be simplified without losing required behavior.
4. Evaluate feedback against the same evidence. Retest accepted fixes and explain rejected suggestions. Record intentional shortcuts and remaining exposure.
5. Lead with actionable findings. If none, state coverage and gaps. Leave publication, approval and merging to the authorized host workflow.

Derived from [recommendation entries 20, 42, 81, 118–120, 123, 130–131](../../memory/skill-recommendations.md).
