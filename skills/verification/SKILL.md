---
name: verification
description: Check a completed change against its acceptance criteria.
---

# Verify an outcome

1. Translate the request into observable success criteria and identify what must remain unchanged. Inspect the final working tree for unintended edits.
2. Choose the smallest test that would catch the defect. Establish a failing baseline when possible, then run it against the final change.
3. Exercise the real entry point, an adverse input and a representative existing caller. For UI work record initial state, actions, visible result and persistence after reload in an authorized test environment.
4. Run applicable project checks and inspect exit status, failures and exclusions. Confirm side effects independently of the return message.
5. Match each claim to fresh evidence. Identify skipped checks and limits. A passing mock proves only the behavior exercised by that mock.

Derived from [recommendation entries 75, 85, 134, 137](../../memory/skill-recommendations.md).
