# Skill recommendations

December 24, 2026 · [Inventory](../SKILLS.md) · Recommendations only

Keep six existing procedures and extract six more from the imports. Offer all twelve by task. Keep the startup instructions limited to routing and the user’s unconditional preferences.

The six additions are **code review, debugging, verification, planning, codebase assessment and research**. Other merges enrich existing procedures or the discovery rules. Handoff verification checks the specification before implementation. Verification checks the result afterward.

## What ships in a skill

All 145 entry points are Markdown. Counting tracked files below each entry directory gives 65 single-file packages, 24 more with only Markdown, 16 with other supporting files and no detected scripts, and 40 with Python, shell or JavaScript-family files. Some scripts are examples or tests. A Markdown-only skill can still require external commands, services or credentials.

The labels below describe bundled files. **MD** means Markdown only. **assets** means additional files with no detected script. **py**, **sh** and **js** include Python, shell including extensionless shell scripts, and JavaScript or TypeScript respectively. The scan excludes shared plugin code outside the skill directory. It does not establish runtime requirements or safety.

For example, [Apple Notes](../library/skills/apple/apple-notes/SKILL.md) is one Markdown file that assumes macOS and the memo command. The two Word packages each contain 15 Python files and have 11 distinct nonempty Python contents in common. The two Google packages have four Python files each and share none byte for byte. Compare behavior before removing dependencies.

## Decision criteria

Keep personal judgment and recurring corrections portable. Consolidate procedures with the same decision and outcome. Keep project knowledge near the project and give each host responsibility for its own tools. Retire means exclude from shared discovery while keeping the source recoverable. The Hermes counter file showed one recorded use across 69 entries, for test-driven development. It cannot measure activity in other hosts.

This follows the [October review](harness-distillation.md#what-to-do-with-the-existing-material) on verification and broker scope. The [execution](agent-execution-broker-spec.md) and [credential](credentials-broker-spec.md) proposals remain valuable project records.

For an operation needed by several clients, define the inputs, result, side effects and failure cases once. Use LLMAgent discovery, policy and dispatch for execution and Comn for shared services where applicable. Keep a working external implementation behind the operation when its outputs pass the required checks. Avoid porting an entire dependency tree just to standardize its language.

## Decisions by entry

Numbers match the field guide. Each link opens the exact package. Each entry appears once.

## Keep · 6 existing procedures

**Instruction maintenance** — Preserve the facts, preferences and corrections distinction. Keep review dates as prompts for judgment. Drop the blanket delete-first advice.

- [2. claude-md-rule-classes](../skills/claude-md-rule-classes/SKILL.md) · MD

**Audience-facing prose** — This captures personal editorial judgment. Invoke it for persuasive copy only.

- [3. copy-iteration-style](../skills/copy-iteration-style/SKILL.md) · MD

**Session continuity** — Keep the small evidence and handoff contract. Verify remembered state and publish one scoped record per handoff.

- [5. cross-session-memory](../skills/cross-session-memory/SKILL.md) · MD

**Build environment** — Keep the preference for project-defined builds and a clean host. Move machine-specific container recipes and exceptions into environment notes.

- [6. toolchain-isolation](../skills/toolchain-isolation/SKILL.md) · MD

**Conformance** — Check upstream conformance separately from house rules. Reconcile versions, dialects and configuration before deciding which validator is wrong.

- [7. upstream-spec-validation](../skills/upstream-spec-validation/SKILL.md) · MD

**Handoff verification** — Preserve producer-generated fixtures, adverse examples and constant checks. Test mutating commands only in safe fixtures.

- [8. verifying-specs-before-handoff](../skills/verifying-specs-before-handoff/SKILL.md) · MD

## Merge · 38 entries to distill

**Session continuity** — Fold the useful wrap checklist into 5. Leave native logging paths and timestamps to the host.

- [124. wrap](../library/extensions/session-wrap/skills/wrap/SKILL.md) · MD

**Audience-facing prose** — Retain voice calibration, reader testing and useful examples as references for 3. Drop generic rewrites and corporate templates as automatic triggers.

- [31. humanizer](../library/skills/creative/humanizer/SKILL.md) · assets
- [93. doc-coauthoring](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/doc-coauthoring/SKILL.md) · MD
- [98. internal-comms](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/internal-comms/SKILL.md) · assets

**Discovery** — Keep one stars lookup rule in context/environment.md and preserve the query examples as reference material.

- [46. github-stars](../library/skills/github-stars/SKILL.md) · MD

**Code review** — Keep one procedure covering change scope, concrete defects, evidence, reviewer feedback and retesting. Leave PR comments and merge authority to the host.

- [20. review-agent](../library/skills/codex-system/review-agent/SKILL.md) · assets
- [42. github-code-review](../library/skills/github/github-code-review/SKILL.md) · MD
- [81. requesting-code-review](../library/skills/software-development/requesting-code-review/SKILL.md) · MD
- [130. receiving-code-review](../library/extensions/superpowers/skills/receiving-code-review/SKILL.md) · MD
- [131. requesting-code-review](../library/extensions/superpowers/skills/requesting-code-review/SKILL.md) · MD

**Debugging** — Use one reproduce, isolate, test and verify loop. Retain Node and Python debugger recipes as optional language references.

- [78. node-inspect-debugger](../library/skills/software-development/node-inspect-debugger/SKILL.md) · MD
- [80. python-debugpy](../library/skills/software-development/python-debugpy/SKILL.md) · MD
- [84. systematic-debugging](../library/skills/software-development/systematic-debugging/SKILL.md) · MD
- [133. systematic-debugging](../library/extensions/superpowers/skills/systematic-debugging/SKILL.md) · js+sh

**Verification** — Combine regression tests, exploratory evidence and fresh completion checks. Use TDD where it fits. Keep a browser reproduction checklist as a reference.

- [75. dogfood](../library/skills/software-development/dogfood/SKILL.md) · MD
- [85. test-driven-development](../library/skills/software-development/test-driven-development/SKILL.md) · MD
- [134. test-driven-development](../library/extensions/superpowers/skills/test-driven-development/SKILL.md) · MD
- [137. verification-before-completion](../library/extensions/superpowers/skills/verification-before-completion/SKILL.md) · MD

**Planning** — Use one short decision procedure for uncertain work. Choose a disposable experiment or a plan, name the acceptance test and stop when uncertainty is resolved.

- [79. plan](../library/skills/software-development/plan/SKILL.md) · MD
- [83. spike](../library/skills/software-development/spike/SKILL.md) · MD
- [125. brainstorming](../library/extensions/superpowers/skills/brainstorming/SKILL.md) · js+sh
- [138. writing-plans](../library/extensions/superpowers/skills/writing-plans/SKILL.md) · MD

**Codebase assessment** — Retain the architecture, operations, risks and evidence report. Make language counts optional input to that report.

- [40. codebase-inspection](../library/skills/github/codebase-inspection/SKILL.md) · MD
- [109. forensic-analysis](../library/extensions/codebase-forensics/skills/forensic-analysis/SKILL.md) · py

**Research** — Start from prior work, preserve source provenance, compare contradictory evidence and produce a brief. Keep paper submission, feeds and wiki conventions as optional references.

- [68. arxiv](../library/skills/research/arxiv/SKILL.md) · py
- [69. blogwatcher](../library/skills/research/blogwatcher/SKILL.md) · MD
- [70. llm-wiki](../library/skills/research/llm-wiki/SKILL.md) · MD
- [72. research-paper-writing](../library/skills/research/research-paper-writing/SKILL.md) · assets
- [92. deep-research](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/deep-research/SKILL.md) · MD

**Instruction maintenance** — Fold trigger design, examples and regression scenarios into 2. Leave front matter and packaging conventions with their respective hosts.

- [21. skill-creator](../library/skills/codex-system/skill-creator/SKILL.md) · py
- [76. hermes-agent-skill-authoring](../library/skills/software-development/hermes-agent-skill-authoring/SKILL.md) · MD
- [103. skill-creator](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/skill-creator/SKILL.md) · py
- [117. skill-development](../library/extensions/plugin-dev/skills/skill-development/SKILL.md) · MD
- [139. writing-skills](../library/extensions/superpowers/skills/writing-skills/SKILL.md) · js

**Code review** — Keep one optional simplification question, a repository-wide scope option and a way to record intentional shortcuts. Drop persistent mode and scoring.

- [118. ponytail](../library/extensions/ponytail/skills/ponytail/SKILL.md) · MD
- [119. ponytail-audit](../library/extensions/ponytail/skills/ponytail-audit/SKILL.md) · MD
- [120. ponytail-debt](../library/extensions/ponytail/skills/ponytail-debt/SKILL.md) · MD
- [123. ponytail-review](../library/extensions/ponytail/skills/ponytail-review/SKILL.md) · MD

## Reference · 36 entries for explicit lookup

**Comn and LLMAgent** — Keep the two design specifications with their projects. Broad triggers about credentials or execution would apply a proposed architecture to unrelated tasks.

- [1. agent-execution-broker](../skills/agent-execution-broker/SKILL.md) · MD
- [4. credentials-broker](../skills/credentials-broker/SKILL.md) · MD

**BEAM repositories** — Preserve the OTP conventions as project guidance. Let the repository select the applicable rules.

- [108. beam-style-rules](../library/extensions/beam-style-guard/skills/beam-style-rules/SKILL.md) · MD

**Creative work** — Keep the visual techniques and templates available by explicit selection. They have distinct outputs and need no always-on routing.

- [23. architecture-diagram](../library/skills/creative/architecture-diagram/SKILL.md) · assets
- [24. ascii-art](../library/skills/creative/ascii-art/SKILL.md) · MD
- [25. ascii-video](../library/skills/creative/ascii-video/SKILL.md) · MD
- [26. baoyu-infographic](../library/skills/creative/baoyu-infographic/SKILL.md) · MD
- [27. claude-design](../library/skills/creative/claude-design/SKILL.md) · MD
- [29. design-md](../library/skills/creative/design-md/SKILL.md) · MD
- [30. excalidraw](../library/skills/creative/excalidraw/SKILL.md) · py
- [32. manim-video](../library/skills/creative/manim-video/SKILL.md) · sh
- [33. p5js](../library/skills/creative/p5js/SKILL.md) · js+sh
- [35. pretext](../library/skills/creative/pretext/SKILL.md) · assets
- [36. sketch](../library/skills/creative/sketch/SKILL.md) · MD
- [37. songwriting-and-ai-music](../library/skills/creative/songwriting-and-ai-music/SKILL.md) · MD
- [86. algorithmic-art](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/algorithmic-art/SKILL.md) · js
- [89. canvas-design](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/canvas-design/SKILL.md) · assets
- [105. theme-factory](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/theme-factory/SKILL.md) · assets
- [110. frontend-design](../library/extensions/frontend-design/skills/frontend-design/SKILL.md) · assets

**Model operations** — Keep backend and benchmarking knowledge close to the actual deployment. Check the installed version before relying on examples.

- [51. evaluating-llms-harness](../library/skills/mlops/evaluation/evaluating-llms-harness/SKILL.md) · MD
- [52. weights-and-biases](../library/skills/mlops/evaluation/weights-and-biases/SKILL.md) · MD
- [53. huggingface-hub](../library/skills/mlops/huggingface-hub/SKILL.md) · MD
- [54. llama-cpp](../library/skills/mlops/inference/llama-cpp/SKILL.md) · MD
- [55. serving-llms-vllm](../library/skills/mlops/inference/serving-llms-vllm/SKILL.md) · MD

**Document conversion** — Preserve format-specific test cases and assets. Pick one implementation per operation after comparing outputs on representative files. Avoid maintaining two copies of the same helper.

- [58. docx](../library/skills/productivity/docx/SKILL.md) · py
- [63. ocr-and-documents](../library/skills/productivity/ocr-and-documents/SKILL.md) · py
- [64. pdf](../library/skills/productivity/pdf/SKILL.md) · py
- [65. powerpoint](../library/skills/productivity/powerpoint/SKILL.md) · py
- [67. xlsx](../library/skills/productivity/xlsx/SKILL.md) · py
- [95. docx](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/docx/SKILL.md) · py
- [101. pdf](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/pdf/SKILL.md) · py
- [102. pptx](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/pptx/SKILL.md) · py+js
- [107. xlsx](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/xlsx/SKILL.md) · py

**Specialized references** — Keep graph analysis, vault conventions and server design available on demand. Do not let a generic code question override the existing CodeGraph rule.

- [47. graphify](../library/skills/graphify/SKILL.md) · assets
- [56. obsidian](../library/skills/note-taking/obsidian/SKILL.md) · MD
- [99. mcp-builder](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/mcp-builder/SKILL.md) · py

## Native · 34 entries for the responsible host

**Agent orchestration** — Use the invoking host’s delegation and lifecycle controls. Preserve CLI recipes only for a host that actually invokes that CLI.

- [13. claude-code](../library/skills/autonomous-ai-agents/claude-code/SKILL.md) · MD
- [14. codex](../library/skills/autonomous-ai-agents/codex/SKILL.md) · MD
- [16. hermes-agent](../library/skills/autonomous-ai-agents/hermes-agent/SKILL.md) · js
- [17. opencode](../library/skills/autonomous-ai-agents/opencode/SKILL.md) · MD

**Desktop and browser control** — The real capabilities depend on the host session, browser, permissions and display. Load only the matching host instructions.

- [15. computer-use](../library/skills/autonomous-ai-agents/computer-use/SKILL.md) · MD
- [88. built-in-browser](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/built-in-browser/SKILL.md) · assets
- [90. chrome-browser](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/chrome-browser/SKILL.md) · assets
- [91. computer-use](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/computer-use/SKILL.md) · assets

**Product-specific workflows** — Use the version supplied by the relevant host for images, docs, installation, desktop inspection, migration and scheduled briefs.

- [18. imagegen](../library/skills/codex-system/imagegen/SKILL.md) · py
- [19. openai-docs](../library/skills/codex-system/openai-docs/SKILL.md) · js+sh
- [22. skill-installer](../library/skills/codex-system/skill-installer/SKILL.md) · py
- [77. inspecting-hermes-desktop-dom](../library/skills/software-development/inspecting-hermes-desktop-dom/SKILL.md) · MD
- [94. docs](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/docs/SKILL.md) · MD
- [97. import-memory](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/import-memory/SKILL.md) · MD
- [100. morning](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/morning/SKILL.md) · assets

**Service integrations** — Keep mail, GitHub, Google and Teams access in the configured client. If multiple hosts need the same operation, expose that operation once through a policy-controlled adapter.

- [39. himalaya](../library/skills/email/himalaya/SKILL.md) · MD
- [41. github-auth](../library/skills/github/github-auth/SKILL.md) · py+sh
- [43. github-issues](../library/skills/github/github-issues/SKILL.md) · MD
- [44. github-pr-workflow](../library/skills/github/github-pr-workflow/SKILL.md) · MD
- [45. github-repo-management](../library/skills/github/github-repo-management/SKILL.md) · MD
- [59. google-workspace](../library/skills/productivity/google-workspace/SKILL.md) · py
- [66. teams-meeting-pipeline](../library/skills/productivity/teams-meeting-pipeline/SKILL.md) · MD
- [96. google-workspace](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/google-workspace/SKILL.md) · py

**Claude plugin development** — Keep these together with Claude plugin projects. Other harnesses have different event and component contracts.

- [111. agent-development](../library/extensions/plugin-dev/skills/agent-development/SKILL.md) · sh
- [112. command-development](../library/extensions/plugin-dev/skills/command-development/SKILL.md) · MD
- [113. hook-development](../library/extensions/plugin-dev/skills/hook-development/SKILL.md) · sh
- [114. mcp-integration](../library/extensions/plugin-dev/skills/mcp-integration/SKILL.md) · assets
- [115. plugin-settings](../library/extensions/plugin-dev/skills/plugin-settings/SKILL.md) · sh
- [116. plugin-structure](../library/extensions/plugin-dev/skills/plugin-structure/SKILL.md) · MD

**Execution lifecycle** — Let the runtime own scheduling, worktrees, review dispatch and completion state. Keep independent task criteria as a note in planning.

- [127. dispatching-parallel-agents](../library/extensions/superpowers/skills/dispatching-parallel-agents/SKILL.md) · MD
- [128. executing-plans](../library/extensions/superpowers/skills/executing-plans/SKILL.md) · sh
- [129. finishing-a-development-branch](../library/extensions/superpowers/skills/finishing-a-development-branch/SKILL.md) · MD
- [132. subagent-driven-development](../library/extensions/superpowers/skills/subagent-driven-development/SKILL.md) · sh
- [135. using-git-worktrees](../library/extensions/superpowers/skills/using-git-worktrees/SKILL.md) · MD

## Retire · 31 entries to exclude from shared discovery

**Apple-only utilities** — Exclude from the shared Linux setup. Restore on a Mac if the corresponding app is in use.

- [9. apple-notes](../library/skills/apple/apple-notes/SKILL.md) · MD
- [10. apple-reminders](../library/skills/apple/apple-reminders/SKILL.md) · MD
- [11. findmy](../library/skills/apple/findmy/SKILL.md) · MD
- [12. imessage](../library/skills/apple/imessage/SKILL.md) · MD

**Specialized services and demos** — Remove from default discovery until a concrete project needs the service, device or workflow. No evidence here establishes that these are unused everywhere.

- [28. comfyui](../library/skills/creative/comfyui/SKILL.md) · py+sh
- [34. popular-web-designs](../library/skills/creative/popular-web-designs/SKILL.md) · MD
- [38. touchdesigner-mcp](../library/skills/creative/touchdesigner-mcp/SKILL.md) · sh
- [48. gif-search](../library/skills/media/gif-search/SKILL.md) · MD
- [49. songsee](../library/skills/media/songsee/SKILL.md) · MD
- [50. youtube-content](../library/skills/media/youtube-content/SKILL.md) · py
- [57. airtable](../library/skills/productivity/airtable/SKILL.md) · MD
- [60. maps](../library/skills/productivity/maps/SKILL.md) · py
- [61. nano-pdf](../library/skills/productivity/nano-pdf/SKILL.md) · MD
- [62. notion](../library/skills/productivity/notion/SKILL.md) · MD
- [71. polymarket](../library/skills/research/polymarket/SKILL.md) · py
- [73. openhue](../library/skills/smart-home/openhue/SKILL.md) · MD
- [74. xurl](../library/skills/social-media/xurl/SKILL.md) · MD

**Framework overhead** — Drop mandatory reviewer counts, published scoreboards, mode help, framework self-diagnosis and instructions that force the framework into every conversation.

- [82. simplify-code](../library/skills/software-development/simplify-code/SKILL.md) · MD
- [121. ponytail-gain](../library/extensions/ponytail/skills/ponytail-gain/SKILL.md) · MD
- [122. ponytail-help](../library/extensions/ponytail/skills/ponytail-help/SKILL.md) · MD
- [126. diagnosing-superpowers](../library/extensions/superpowers/skills/diagnosing-superpowers/SKILL.md) · MD
- [136. using-superpowers](../library/extensions/superpowers/skills/using-superpowers/SKILL.md) · MD

**Vendor-specific presentation** — Remove vendor branding, Slack GIF packaging and hosted artifact scaffolding from shared discovery. Retrieve them for a specific deliverable if needed.

- [87. brand-guidelines](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/brand-guidelines/SKILL.md) · assets
- [104. slack-gif-creator](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/slack-gif-creator/SKILL.md) · py
- [106. web-artifacts-builder](../library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/web-artifacts-builder/SKILL.md) · sh

**OpenClaw packaging** — Keep these out of discovery. They already live under a hidden directory and add no separate workflow to the proposed set.

- [140. ponytail-audit](../library/extensions/ponytail/.openclaw/skills/ponytail-audit/SKILL.md) · MD
- [141. ponytail-debt](../library/extensions/ponytail/.openclaw/skills/ponytail-debt/SKILL.md) · MD
- [142. ponytail-gain](../library/extensions/ponytail/.openclaw/skills/ponytail-gain/SKILL.md) · MD
- [143. ponytail-help](../library/extensions/ponytail/.openclaw/skills/ponytail-help/SKILL.md) · MD
- [144. ponytail-review](../library/extensions/ponytail/.openclaw/skills/ponytail-review/SKILL.md) · MD
- [145. ponytail](../library/extensions/ponytail/.openclaw/skills/ponytail/SKILL.md) · MD
