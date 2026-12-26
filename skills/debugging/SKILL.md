---
name: debugging
description: Reproduce and isolate a failure.
---

# Isolate a failure

1. Capture the exact symptom, input, environment, version and last known good state. Remove secrets from the reproduction. Use a disposable fixture for mutations.
2. Reproduce with the smallest representative input. For intermittent failures record trial counts, seed, timing and a control.
3. Follow the data across boundaries until expected and observed behavior diverge. State a hypothesis and a result that would disprove it. Change one variable per trial.
4. Add a regression check that fails for the observed reason. Correct the cause, run that check and exercise a neighboring unaffected case.
5. Report the mechanism, before and after evidence and any remaining uncertainty. Consult language-specific debugger references only when needed.

Derived from [recommendation entries 78, 80, 84, 133](../../memory/skill-recommendations.md).
