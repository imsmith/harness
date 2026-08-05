---
name: verifying-specs-before-handoff
description: Use when writing an implementation plan, spec, task brief, or subagent dispatch that contains code, commands, regexes, test assertions, log or wire formats, or configuration values — and before handing any of it to an implementer, subagent, or future session. Also use when specifying test fixtures, or when copying a constant from existing code.
---

# Verifying Specs Before Handoff

Code in a plan is production code that nobody has run. It gets transcribed
faithfully and shipped. The implementer will not catch your bug — they were
told to follow the plan, and they will.

**A faithful implementation of a wrong spec passes every review.** Review
compares the code to the plan. If the plan is wrong, review finds nothing.
That is why these defects survive gates that catch ordinary bugs.

## The rule

**Every code block runs before it enters the document.**

Write it in a scratchpad, execute it against real input, then paste the version
that worked. Not the version you believe works.

This is not "build the thing." Running a script in a scratchpad to see whether
it errors is not implementing the feature — it is checking your own work before
someone else depends on it.

## Four checks, in order

**1. Execute it.** Every script, command, regex, and assertion. Watch it run.
A pattern beginning with `-` is parsed as an option. A `grep -c` counts your own
comment. A global flag reused per-iteration silences later output. None of these
are visible by reading.

**2. Take fixtures from the producer, never your hand.** If component B parses
component A's output, generate the fixture by *running A*. A hand-written
fixture encodes your belief about A's format, so the test validates that belief
twice and reality zero times — and passes while the integration is broken.

**3. Give every matcher three input shapes.** The canonical one, the one the
caller actually sends, and one hostile one — embedded delimiter, empty, prefixed,
multi-line. Fixtures that share a shape test one case written N times.

**4. Verify inherited constants.** A value copied from working code carries
meaning you have not checked. Confirm the unit and semantics against
documentation before writing it into a constraint. Consistency is not
correctness — copying an idiom copies its bugs, and no test will flag it.

## Never state a number twice

"Five failure modes" above four bullets. `30` assertions when there are `31`.
A count in a description and a different count in the body. Derive it, or check
both sites before shipping. Anything stated twice eventually disagrees.

## Red flags — STOP

- "I'll note it as pseudocode" — implementers transcribe pseudocode literally
- "The implementer will catch it"
- "It's too simple to run"
- "Running it would be building the tool"
- "I verified by reading it through"
- "The tests in the plan cover this" — those tests are also unrun prose
- Every fixture in your test block has the same shape
- You wrote a format spec and a parser for it in the same document

## Rationalizations

| Excuse | Reality |
|---|---|
| "Don't build the tool" means don't run anything | Executing a snippet in a scratchpad is not implementing the feature. The constraint is about scope, not verification. |
| "Time is short, the plan is the deliverable" | A broken plan costs a full fix round plus a review cycle. Running the code costs seconds. |
| "Manual read-through of the regex and jq paths" | This exact sentence preceded a secret-scanner that failed open on a real AWS key. Reading does not execute. |
| "It's a plan, not code" | It becomes code, unchanged, by design. |
| "The reviewer will find it" | Reviewers check code against the plan. Your plan is the reference — it cannot fail its own comparison. |

## The stronger move

Where you can, **do not put code in the plan at all.** Write the script into the
repository, test it, and have the plan point at the tested artifact and state
what it must do. This deletes the transcription step, and transcription is where
faithful-implementation-of-a-wrong-spec becomes possible.

A plan that says *"run `scripts/validate.sh`; it must exit 1 on a malformed
skill"* cannot be mis-transcribed. A plan containing forty lines of bash can.

---

*correction · origin 2026-08-05 (twenty-one defects across two supervised
multi-agent sessions; every one originated in the plan or spec, none in an
implementation) · review 2026-11-05*
