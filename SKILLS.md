# Skill field guide

For everyday use, see [12 shared procedures](skills/shared.tcldata) or run
`./harness skills`. The numbered list below preserves the original IDs.

**130 distinct names · 139 catalog entries · 6 additional OpenClaw variants**

Snapshot of the shared collection at `5e65c1a`, December 24, 2026. Numbers 1–139
follow the catalog order at that revision. Numbers 140–145
are tracked inside a hidden plugin directory that the catalog skips. This guide
covers packages under `skills/` and `library/`. Private backups, historical
snapshots, separate repositories and live-only installations are outside its scope.

Each entry explains when to use the skill and links to its exact instructions.
Platforms and dependencies are declarations from the package where available.
Availability, authorization and compatibility depend on the host. This guide
does not activate any skill. The [shared context](CONTEXT.md) governs routing.

## Browse by collection

| Entries | Collection | Count |
| --- | --- | ---: |
| 1–8 | [Authored procedures](#authored-procedures) | 8 |
| 9–12 | [Apple apps and devices](#apple-apps-and-devices) | 4 |
| 13–17 | [Agent orchestration and desktop control](#agent-orchestration-and-desktop-control) | 5 |
| 18–22 | [Codex system skills](#codex-system-skills) | 5 |
| 23–38 | [Design, animation and creative production](#design-animation-and-creative-production) | 16 |
| 39 | [Email](#email) | 1 |
| 40–47 | [GitHub and repository analysis](#github-and-repository-analysis) | 8 |
| 48–50 | [Media retrieval and analysis](#media-retrieval-and-analysis) | 3 |
| 51–55 | [Models, evaluation and experiment tracking](#models-evaluation-and-experiment-tracking) | 5 |
| 56–67 | [Notes, office files and productivity](#notes-office-files-and-productivity) | 12 |
| 68–72 | [Research and knowledge management](#research-and-knowledge-management) | 5 |
| 73–74 | [Home automation and social media](#home-automation-and-social-media) | 2 |
| 75–85 | [Software development and debugging](#software-development-and-debugging) | 11 |
| 86–107 | [Synced Claude skills](#synced-claude-skills) | 22 |
| 108–110 | [BEAM, technical assessment and frontend design](#beam-technical-assessment-and-frontend-design) | 3 |
| 111–117 | [Claude plugin development](#claude-plugin-development) | 7 |
| 118–123 | [Ponytail simplification tools](#ponytail-simplification-tools) | 6 |
| 124 | [Session wrap](#session-wrap) | 1 |
| 125–139 | [Superpowers development workflows](#superpowers-development-workflows) | 15 |
| 140–145 | [OpenClaw variants outside the catalog](#openclaw-variants-outside-the-catalog) | 6 |

## Choosing between variants

The first nine names have multiple catalog entries. The last six have an additional OpenClaw package. A shared name does not establish identical behavior or interchangeable assets.

| Skill | First entry | Other entry |
| --- | --- | --- |
| computer-use | Hermes [15](#15-computer-use) | Synced [91](#91-computer-use) |
| docx | Productivity [58](#58-docx) | Synced [95](#95-docx) |
| google-workspace | Productivity [59](#59-google-workspace) | Synced [96](#96-google-workspace) |
| pdf | Productivity [64](#64-pdf) | Synced [101](#101-pdf) |
| requesting-code-review | Software development [81](#81-requesting-code-review) | Superpowers [131](#131-requesting-code-review) |
| skill-creator | Codex [21](#21-skill-creator) | Synced [103](#103-skill-creator) |
| systematic-debugging | Software development [84](#84-systematic-debugging) | Superpowers [133](#133-systematic-debugging) |
| test-driven-development | Software development [85](#85-test-driven-development) | Superpowers [134](#134-test-driven-development) |
| xlsx | Productivity [67](#67-xlsx) | Synced [107](#107-xlsx) |
| ponytail | Ponytail [118](#118-ponytail) | OpenClaw [145](#145-ponytail) |
| ponytail-audit | Ponytail [119](#119-ponytail-audit) | OpenClaw [140](#140-ponytail-audit) |
| ponytail-debt | Ponytail [120](#120-ponytail-debt) | OpenClaw [141](#141-ponytail-debt) |
| ponytail-gain | Ponytail [121](#121-ponytail-gain) | OpenClaw [142](#142-ponytail-gain) |
| ponytail-help | Ponytail [122](#122-ponytail-help) | OpenClaw [143](#143-ponytail-help) |
| ponytail-review | Ponytail [123](#123-ponytail-review) | OpenClaw [144](#144-ponytail-review) |

## Alphabetical lookup

**A** · [agent-development](#111-agent-development) · [agent-execution-broker](#1-agent-execution-broker) · [airtable](#57-airtable) · [algorithmic-art](#86-algorithmic-art) · [apple-notes](#9-apple-notes) · [apple-reminders](#10-apple-reminders) · [architecture-diagram](#23-architecture-diagram) · [arxiv](#68-arxiv) · [ascii-art](#24-ascii-art) · [ascii-video](#25-ascii-video)

**B** · [baoyu-infographic](#26-baoyu-infographic) · [beam-style-rules](#108-beam-style-rules) · [blogwatcher](#69-blogwatcher) · [brainstorming](#125-brainstorming) · [brand-guidelines](#87-brand-guidelines) · [built-in-browser](#88-built-in-browser)

**C** · [canvas-design](#89-canvas-design) · [chrome-browser](#90-chrome-browser) · [claude-code](#13-claude-code) · [claude-design](#27-claude-design) · [claude-md-rule-classes](#2-claude-md-rule-classes) · [codebase-inspection](#40-codebase-inspection) · [codex](#14-codex) · [comfyui](#28-comfyui) · [command-development](#112-command-development) · [computer-use](#15-computer-use) ([91](#91-computer-use)) · [copy-iteration-style](#3-copy-iteration-style) · [credentials-broker](#4-credentials-broker) · [cross-session-memory](#5-cross-session-memory)

**D** · [deep-research](#92-deep-research) · [design-md](#29-design-md) · [diagnosing-superpowers](#126-diagnosing-superpowers) · [dispatching-parallel-agents](#127-dispatching-parallel-agents) · [doc-coauthoring](#93-doc-coauthoring) · [docs](#94-docs) · [docx](#58-docx) ([95](#95-docx)) · [dogfood](#75-dogfood)

**E** · [evaluating-llms-harness](#51-evaluating-llms-harness) · [excalidraw](#30-excalidraw) · [executing-plans](#128-executing-plans)

**F** · [findmy](#11-findmy) · [finishing-a-development-branch](#129-finishing-a-development-branch) · [forensic-analysis](#109-forensic-analysis) · [frontend-design](#110-frontend-design)

**G** · [gif-search](#48-gif-search) · [github-auth](#41-github-auth) · [github-code-review](#42-github-code-review) · [github-issues](#43-github-issues) · [github-pr-workflow](#44-github-pr-workflow) · [github-repo-management](#45-github-repo-management) · [github-stars](#46-github-stars) · [google-workspace](#59-google-workspace) ([96](#96-google-workspace)) · [graphify](#47-graphify)

**H** · [hermes-agent](#16-hermes-agent) · [hermes-agent-skill-authoring](#76-hermes-agent-skill-authoring) · [himalaya](#39-himalaya) · [hook-development](#113-hook-development) · [huggingface-hub](#53-huggingface-hub) · [humanizer](#31-humanizer)

**I** · [imagegen](#18-imagegen) · [imessage](#12-imessage) · [import-memory](#97-import-memory) · [inspecting-hermes-desktop-dom](#77-inspecting-hermes-desktop-dom) · [internal-comms](#98-internal-comms)

**L** · [llama-cpp](#54-llama-cpp) · [llm-wiki](#70-llm-wiki)

**M** · [manim-video](#32-manim-video) · [maps](#60-maps) · [mcp-builder](#99-mcp-builder) · [mcp-integration](#114-mcp-integration) · [morning](#100-morning)

**N** · [nano-pdf](#61-nano-pdf) · [node-inspect-debugger](#78-node-inspect-debugger) · [notion](#62-notion)

**O** · [obsidian](#56-obsidian) · [ocr-and-documents](#63-ocr-and-documents) · [openai-docs](#19-openai-docs) · [opencode](#17-opencode) · [openhue](#73-openhue)

**P** · [p5js](#33-p5js) · [pdf](#64-pdf) ([101](#101-pdf)) · [plan](#79-plan) · [plugin-settings](#115-plugin-settings) · [plugin-structure](#116-plugin-structure) · [polymarket](#71-polymarket) · [ponytail](#118-ponytail) ([145](#145-ponytail)) · [ponytail-audit](#119-ponytail-audit) ([140](#140-ponytail-audit)) · [ponytail-debt](#120-ponytail-debt) ([141](#141-ponytail-debt)) · [ponytail-gain](#121-ponytail-gain) ([142](#142-ponytail-gain)) · [ponytail-help](#122-ponytail-help) ([143](#143-ponytail-help)) · [ponytail-review](#123-ponytail-review) ([144](#144-ponytail-review)) · [popular-web-designs](#34-popular-web-designs) · [powerpoint](#65-powerpoint) · [pptx](#102-pptx) · [pretext](#35-pretext) · [python-debugpy](#80-python-debugpy)

**R** · [receiving-code-review](#130-receiving-code-review) · [requesting-code-review](#81-requesting-code-review) ([131](#131-requesting-code-review)) · [research-paper-writing](#72-research-paper-writing) · [review-agent](#20-review-agent)

**S** · [serving-llms-vllm](#55-serving-llms-vllm) · [simplify-code](#82-simplify-code) · [sketch](#36-sketch) · [skill-creator](#21-skill-creator) ([103](#103-skill-creator)) · [skill-development](#117-skill-development) · [skill-installer](#22-skill-installer) · [slack-gif-creator](#104-slack-gif-creator) · [songsee](#49-songsee) · [songwriting-and-ai-music](#37-songwriting-and-ai-music) · [spike](#83-spike) · [subagent-driven-development](#132-subagent-driven-development) · [systematic-debugging](#84-systematic-debugging) ([133](#133-systematic-debugging))

**T** · [teams-meeting-pipeline](#66-teams-meeting-pipeline) · [test-driven-development](#85-test-driven-development) ([134](#134-test-driven-development)) · [theme-factory](#105-theme-factory) · [toolchain-isolation](#6-toolchain-isolation) · [touchdesigner-mcp](#38-touchdesigner-mcp)

**U** · [upstream-spec-validation](#7-upstream-spec-validation) · [using-git-worktrees](#135-using-git-worktrees) · [using-superpowers](#136-using-superpowers)

**V** · [verification-before-completion](#137-verification-before-completion) · [verifying-specs-before-handoff](#8-verifying-specs-before-handoff)

**W** · [web-artifacts-builder](#106-web-artifacts-builder) · [weights-and-biases](#52-weights-and-biases) · [wrap](#124-wrap) · [writing-plans](#138-writing-plans) · [writing-skills](#139-writing-skills)

**X** · [xlsx](#67-xlsx) ([107](#107-xlsx)) · [xurl](#74-xurl)

**Y** · [youtube-content](#50-youtube-content)

## Authored procedures

### 1. agent-execution-broker

Separates mistakes caught by the harness from attacks contained by the operating system. Describes per-tier broker processes, Unix sockets and why a blast-radius score cannot grant execution authority.

[`skills/agent-execution-broker/SKILL.md`](skills/agent-execution-broker/SKILL.md)

### 2. claude-md-rule-classes

Classifies instruction-file rules as facts, preferences or corrections. Explains when to date and revisit a correction, when to retire it, and when a conditional instruction belongs in a skill.

[`skills/claude-md-rule-classes/SKILL.md`](skills/claude-md-rule-classes/SKILL.md)

### 3. copy-iteration-style

Edits persuasive prose around named actors, concrete mechanisms and what the reader can infer. Draws a boundary between copy for an audience and technical explanations addressed to Ian.

[`skills/copy-iteration-style/SKILL.md`](skills/copy-iteration-style/SKILL.md)

### 4. credentials-broker

Describes a host-side broker for cloud credentials and secrets. Adapter shims expose familiar interfaces such as SSH agents and cloud metadata services so consumers can use existing clients.

[`skills/credentials-broker/SKILL.md`](skills/credentials-broker/SKILL.md)

### 5. cross-session-memory

Recovers the relevant ledger and project records, checks old completion claims against current evidence, and writes scoped handoffs with unresolved questions. Distinguishes shared records from native harness memory.

[`skills/cross-session-memory/SKILL.md`](skills/cross-session-memory/SKILL.md)

### 6. toolchain-isolation

Keeps project builds in their declared environments. Documents the local exceptions for Erlang, Elixir and Tcl, and the container workflow for other SDKs, dependencies and compilers.

[`skills/toolchain-isolation/SKILL.md`](skills/toolchain-isolation/SKILL.md)

### 7. upstream-spec-validation

Selects the ecosystem’s upstream validator for a standardized file format. Separates format conformance from extra constraints imposed by the project’s own checks.

[`skills/upstream-spec-validation/SKILL.md`](skills/upstream-spec-validation/SKILL.md)

### 8. verifying-specs-before-handoff

Checks plans before another person or agent implements them. Runs examples, obtains fixtures from the actual producer, exercises matchers with several input shapes and verifies inherited constants.

[`skills/verifying-specs-before-handoff/SKILL.md`](skills/verifying-specs-before-handoff/SKILL.md)

## Apple apps and devices

### 9. apple-notes

Searches, creates and edits Apple Notes through the memo CLI. Covers folder selection and limitations of terminal access to content in Notes.

Platforms macOS · Commands `memo` · Version 1.0.1

[`library/skills/apple/apple-notes/SKILL.md`](library/skills/apple/apple-notes/SKILL.md)

### 10. apple-reminders

Lists reminder collections, interprets dates and manages tasks through remindctl. Covers creating a reminder, checking what is due and marking work complete.

Platforms macOS · Commands `remindctl` · Version 1.0.0

[`library/skills/apple/apple-reminders/SKILL.md`](library/skills/apple/apple-reminders/SKILL.md)

### 11. findmy

Locates devices and AirTags through the macOS Find My interface. Describes screenshot-based inspection and a more structured UI automation route.

Platforms macOS · Version 1.0.0

[`library/skills/apple/findmy/SKILL.md`](library/skills/apple/findmy/SKILL.md)

### 12. imessage

Reads chat history, watches for new messages and sends messages or attachments through Messages on macOS. Covers service selection between iMessage and SMS.

Platforms macOS · Commands `imsg` · Version 1.0.0

[`library/skills/apple/imessage/SKILL.md`](library/skills/apple/imessage/SKILL.md)

## Agent orchestration and desktop control

### 13. claude-code

Runs Claude Code from another agent. Compares one-shot prompts with interactive terminal sessions and covers dialogs, progress monitoring and collecting the result.

Platforms Linux, macOS, Windows · Version 2.2.1

[`library/skills/autonomous-ai-agents/claude-code/SKILL.md`](library/skills/autonomous-ai-agents/claude-code/SKILL.md)

### 14. codex

Hands a coding or review task to the Codex CLI. Covers working directory, execution flags, longer background runs and limitations when launched through the Hermes gateway.

Platforms Linux, macOS, Windows · Version 1.0.1

[`library/skills/autonomous-ai-agents/codex/SKILL.md`](library/skills/autonomous-ai-agents/codex/SKILL.md)

### 15. computer-use

Uses the Hermes desktop tool to inspect windows and send targeted input in the background. Checks the result after each action and describes when foreground interaction may be needed.

Platforms macOS, Windows, Linux · Version 2.0.0

[`library/skills/autonomous-ai-agents/computer-use/SKILL.md`](library/skills/autonomous-ai-agents/computer-use/SKILL.md) · See also [91](#91-computer-use)

### 16. hermes-agent

Routes Hermes configuration, themes, integrations, extensions and agent orchestration questions to task-specific references. Identifies configuration paths and ways to verify behavior.

Platforms Linux, macOS, Windows · Version 3.1.0

[`library/skills/autonomous-ai-agents/hermes-agent/SKILL.md`](library/skills/autonomous-ai-agents/hermes-agent/SKILL.md)

### 17. opencode

Runs OpenCode as a coding delegate. Covers finding the correct executable, one-shot prompts, interactive background sessions and reviewing the resulting changes.

Platforms Linux, macOS, Windows · Version 1.2.0

[`library/skills/autonomous-ai-agents/opencode/SKILL.md`](library/skills/autonomous-ai-agents/opencode/SKILL.md)

## Codex system skills

### 18. imagegen

Chooses between generating a raster image and editing a supplied one. Covers references, transparency, prompt construction and selecting the appropriate image workflow.

[`library/skills/codex-system/imagegen/SKILL.md`](library/skills/codex-system/imagegen/SKILL.md)

### 19. openai-docs

Routes OpenAI and Codex setup, model, pricing and troubleshooting questions to the relevant primary documentation. Separates questions answered by documentation from local execution.

[`library/skills/codex-system/openai-docs/SKILL.md`](library/skills/codex-system/openai-docs/SKILL.md)

### 20. review-agent

Reviews a defined change in read-only mode. Prioritizes reproducible, actionable defects introduced by the patch and explains how to report each finding.

[`library/skills/codex-system/review-agent/SKILL.md`](library/skills/codex-system/review-agent/SKILL.md)

### 21. skill-creator

Packages a Codex skill around a narrow trigger. Explains what belongs in the main instructions, what to move into references and when reusable scripts or assets help.

[`library/skills/codex-system/skill-creator/SKILL.md`](library/skills/codex-system/skill-creator/SKILL.md) · See also [103](#103-skill-creator)

### 22. skill-installer

Lists curated Codex skills or retrieves a named package from a repository path. Covers destination selection, existing installations and discovery after installation.

[`library/skills/codex-system/skill-installer/SKILL.md`](library/skills/codex-system/skill-installer/SKILL.md)

## Design, animation and creative production

### 23. architecture-diagram

Builds a dark SVG architecture diagram inside HTML. Defines the visual language for services, boundaries and connections, then covers layout and rendering.

Platforms Linux, macOS, Windows · Version 1.0.0

[`library/skills/creative/architecture-diagram/SKILL.md`](library/skills/creative/architecture-diagram/SKILL.md)

### 24. ascii-art

Creates letter banners, speech bubbles, boxed text and character-based renderings of images. Compares local terminal utilities with remote conversion options.

Platforms Linux, macOS, Windows · Version 4.0.0

[`library/skills/creative/ascii-art/SKILL.md`](library/skills/creative/ascii-art/SKILL.md)

### 25. ascii-video

Turns video or audio into animated character grids. Covers the conversion pipeline, color, motion and export to MP4 or GIF.

Platforms Linux, macOS, Windows

[`library/skills/creative/ascii-video/SKILL.md`](library/skills/creative/ascii-video/SKILL.md)

### 26. baoyu-infographic

Pairs one of 21 infographic layouts with one of 21 visual styles. Maps content structure to a layout and explains how to specify the final graphic.

Platforms Linux, macOS, Windows · Version 1.56.1

[`library/skills/creative/baoyu-infographic/SKILL.md`](library/skills/creative/baoyu-infographic/SKILL.md)

### 27. claude-design

Produces a standalone HTML landing page, presentation or interactive prototype from a design brief in a CLI environment. Distinguishes one-off design work from reusable design systems.

Platforms Linux, macOS, Windows · Version 1.1.0

[`library/skills/creative/claude-design/SKILL.md`](library/skills/creative/claude-design/SKILL.md)

### 28. comfyui

Runs diffusion workflows for images, video or audio using ComfyUI. Explains workflow selection, the interface to the backend and how outputs are collected.

Platforms macOS, Linux, Windows · Commands `python3` · Version 5.1.0

[`library/skills/creative/comfyui/SKILL.md`](library/skills/creative/comfyui/SKILL.md)

### 29. design-md

Writes and validates DESIGN.md files. Encodes color, typography, components and design tokens in a form that can be reused or exported.

Platforms Linux, macOS, Windows · Version 1.1.0

[`library/skills/creative/design-md/SKILL.md`](library/skills/creative/design-md/SKILL.md)

### 30. excalidraw

Produces editable, hand-drawn diagrams as Excalidraw JSON. Covers shapes, labels and connections for architecture, flow and sequence diagrams.

Platforms Linux, macOS, Windows · Version 1.0.1

[`library/skills/creative/excalidraw/SKILL.md`](library/skills/creative/excalidraw/SKILL.md)

### 31. humanizer

Revises generic or mechanical writing. Identifies recurring language patterns, calibrates against a voice sample and restores specific detail and natural phrasing.

Platforms Linux, macOS, Windows · Version 2.5.1

[`library/skills/creative/humanizer/SKILL.md`](library/skills/creative/humanizer/SKILL.md)

### 32. manim-video

Plans and renders mathematical or algorithmic animations with Manim Community Edition. Covers scene structure, visual pacing, project setup and rendering.

Platforms Linux, macOS, Windows · Version 1.0.0

[`library/skills/creative/manim-video/SKILL.md`](library/skills/creative/manim-video/SKILL.md)

### 33. p5js

Builds interactive p5.js sketches, including generative compositions, shaders and 3D scenes. Covers choosing a rendering mode and organizing a browser-based sketch.

Platforms Linux, macOS, Windows · Version 1.0.0

[`library/skills/creative/p5js/SKILL.md`](library/skills/creative/p5js/SKILL.md)

### 34. popular-web-designs

Uses a collection of 54 design references to guide HTML and CSS choices. Covers typography substitutions and the visual conventions of each system.

Platforms Linux, macOS, Windows · Version 1.0.0

[`library/skills/creative/popular-web-designs/SKILL.md`](library/skills/creative/popular-web-designs/SKILL.md)

### 35. pretext

Measures multiline text without repeatedly querying browser layout. Uses those measurements for creative browser demos with dynamic typography and custom wrapping.

Platforms Linux, macOS, Windows · Version 1.0.0

[`library/skills/creative/pretext/SKILL.md`](library/skills/creative/pretext/SKILL.md)

### 36. sketch

Builds two or three deliberately different HTML mockups for comparison. Useful for deciding which design direction to pursue before investing in production code.

Platforms Linux, macOS, Windows · Version 1.0.1

[`library/skills/creative/sketch/SKILL.md`](library/skills/creative/sketch/SKILL.md)

### 37. songwriting-and-ai-music

Develops song structure, rhyme, meter, dynamics and emotional progression. Translates the musical direction into lyrics and prompts suitable for Suno.

Platforms Linux, macOS, Windows

[`library/skills/creative/songwriting-and-ai-music/SKILL.md`](library/skills/creative/songwriting-and-ai-music/SKILL.md)

### 38. touchdesigner-mcp

Controls a TouchDesigner project through the twozero MCP integration. Describes setup, operator manipulation, tool selection and checking changes in the running application.

Platforms Linux, macOS, Windows · Version 1.1.0

[`library/skills/creative/touchdesigner-mcp/SKILL.md`](library/skills/creative/touchdesigner-mcp/SKILL.md)

## Email

### 39. himalaya

Manages IMAP and SMTP mail from a terminal. Covers accounts, reading and searching messages, composition and the way Hermes invokes Himalaya.

Platforms Linux, macOS, Windows · Commands `himalaya` · Version 1.1.0

[`library/skills/email/himalaya/SKILL.md`](library/skills/email/himalaya/SKILL.md)

## GitHub and repository analysis

### 40. codebase-inspection

Profiles a repository by language and line counts. Explains directory exclusions and filters so generated or vendored files do not dominate the summary.

Platforms Linux, macOS, Windows · Commands `pygount` · Version 1.0.0

[`library/skills/github/codebase-inspection/SKILL.md`](library/skills/github/codebase-inspection/SKILL.md)

### 41. github-auth

Determines which GitHub access method is already configured and explains Git-only, SSH, HTTPS and GitHub CLI setup paths.

Platforms Linux, macOS, Windows · Version 1.1.0

[`library/skills/github/github-auth/SKILL.md`](library/skills/github/github-auth/SKILL.md)

### 42. github-code-review

Reviews a local diff before push or an open GitHub pull request. Covers summarizing findings, placing line-specific comments and submitting a review.

Platforms Linux, macOS, Windows · Version 1.1.0

[`library/skills/github/github-code-review/SKILL.md`](library/skills/github/github-code-review/SKILL.md)

### 43. github-issues

Searches, creates and triages GitHub issues. Includes reproducible bug reports, labels, assignment and updates through the CLI or REST API.

Platforms Linux, macOS, Windows · Version 1.1.0

[`library/skills/github/github-issues/SKILL.md`](library/skills/github/github-issues/SKILL.md)

### 44. github-pr-workflow

Walks a change from branch creation through commits, pull request creation, check monitoring and merge. Includes guidance for recording the test plan.

Platforms Linux, macOS, Windows · Version 1.1.0

[`library/skills/github/github-pr-workflow/SKILL.md`](library/skills/github/github-pr-workflow/SKILL.md)

### 45. github-repo-management

Handles repository administration, including cloning, creation, forks, remotes and releases. Explains command-line and API options.

Platforms Linux, macOS, Windows · Version 1.1.0

[`library/skills/github/github-repo-management/SKILL.md`](library/skills/github/github-repo-management/SKILL.md)

### 46. github-stars

Searches Ian’s locally published GitHub stars for prior discoveries. Uses project activity and archive status to assess candidates and the taste profile to inform open choices.

[`library/skills/github-stars/SKILL.md`](library/skills/github-stars/SKILL.md)

### 47. graphify

Builds or queries a graph of code and project relationships. Covers updating an existing graph, interpreting connected files and choosing the correct interpreter for graph commands.

[`library/skills/graphify/SKILL.md`](library/skills/graphify/SKILL.md)

## Media retrieval and analysis

### 48. gif-search

Searches Tenor, inspects GIF metadata and downloads a chosen rendition. Covers API parameters, result selection and required credentials.

Platforms Linux, macOS, Windows · Commands `curl`, `jq` · Environment variables `TENOR_API_KEY` · Version 1.1.0

[`library/skills/media/gif-search/SKILL.md`](library/skills/media/gif-search/SKILL.md)

### 49. songsee

Generates spectrograms and other audio visualizations from sound files. Compares mel, chroma and MFCC views and the flags that control each rendering.

Platforms Linux, macOS, Windows · Commands `songsee` · Version 1.0.0

[`library/skills/media/songsee/SKILL.md`](library/skills/media/songsee/SKILL.md)

### 50. youtube-content

Retrieves a YouTube transcript and reshapes it into a summary, thread or article. Covers output formats and what to do when transcript retrieval fails.

Platforms Linux, macOS, Windows

[`library/skills/media/youtube-content/SKILL.md`](library/skills/media/youtube-content/SKILL.md)

## Models, evaluation and experiment tracking

### 51. evaluating-llms-harness

Benchmarks language models with the evaluation harness. Covers task selection, model backends, common benchmark runs and troubleshooting evaluation settings.

Platforms Linux, macOS · Dependencies `lm-eval`, `transformers`, `vllm` · Version 1.0.1

[`library/skills/mlops/evaluation/evaluating-llms-harness/SKILL.md`](library/skills/mlops/evaluation/evaluating-llms-harness/SKILL.md)

### 52. weights-and-biases

Tracks training runs, logs metrics and compares experiments in Weights & Biases. Covers parameter sweeps, versioned artifacts, dashboards and model registration.

Platforms Linux, macOS, Windows · Dependencies `wandb` · Version 1.0.1

[`library/skills/mlops/evaluation/weights-and-biases/SKILL.md`](library/skills/mlops/evaluation/weights-and-biases/SKILL.md)

### 53. huggingface-hub

Searches Hugging Face Hub and transfers datasets or model files using the hf CLI. Covers repository-specific operations and advanced download options.

Platforms Linux, macOS, Windows · Version 1.0.1

[`library/skills/mlops/huggingface-hub/SKILL.md`](library/skills/mlops/huggingface-hub/SKILL.md)

### 54. llama-cpp

Finds and runs GGUF models locally. Explains quantization choices, command-line inference and using llama.cpp from Python.

Platforms Linux, macOS, Windows · Dependencies `llama-cpp-python>=0.2.0` · Version 2.1.2

[`library/skills/mlops/inference/llama-cpp/SKILL.md`](library/skills/mlops/inference/llama-cpp/SKILL.md)

### 55. serving-llms-vllm

Serves models with vLLM through an OpenAI-compatible interface. Covers throughput, quantization, deployment choices and common serving problems.

Platforms Linux, macOS · Dependencies `vllm`, `torch`, `transformers` · Version 1.0.1

[`library/skills/mlops/inference/serving-llms-vllm/SKILL.md`](library/skills/mlops/inference/serving-llms-vllm/SKILL.md)

## Notes, office files and productivity

### 56. obsidian

Works directly with Markdown in an Obsidian vault. Covers finding notes, targeted edits, appending content and maintaining links between notes.

Platforms Linux, macOS, Windows

[`library/skills/note-taking/obsidian/SKILL.md`](library/skills/note-taking/obsidian/SKILL.md)

### 57. airtable

Queries and updates Airtable records using HTTP. Includes field-specific request shapes, filters, pagination and upserts.

Platforms Linux, macOS, Windows · Commands `curl` · Environment variables `AIRTABLE_API_KEY` · Version 1.1.0

[`library/skills/productivity/airtable/SKILL.md`](library/skills/productivity/airtable/SKILL.md)

### 58. docx

Creates Word reports and templates, reads existing documents and edits individual XML elements. Covers comments, tracked changes and verification after repacking.

Platforms Linux, macOS, Windows · Version 1.0.0

[`library/skills/productivity/docx/SKILL.md`](library/skills/productivity/docx/SKILL.md) · See also [95](#95-docx)

### 59. google-workspace

Uses Hermes-managed Google authorization for Gmail, Calendar, Drive, Contacts, Docs and Sheets. Chooses the gws command-line backend or a bundled Python fallback.

Platforms Linux, macOS, Windows · Version 1.1.0

[`library/skills/productivity/google-workspace/SKILL.md`](library/skills/productivity/google-workspace/SKILL.md) · See also [96](#96-google-workspace)

### 60. maps

Converts addresses and coordinates, looks up nearby places and estimates routes using OpenStreetMap and OSRM. Also covers time zones and received location pins.

Platforms Linux, macOS, Windows · Version 1.2.0

[`library/skills/productivity/maps/SKILL.md`](library/skills/productivity/maps/SKILL.md)

### 61. nano-pdf

Makes a targeted text change to an existing PDF from a natural-language instruction. Designed for a specific page or correction.

Platforms Linux, macOS, Windows · Version 1.0.0

[`library/skills/productivity/nano-pdf/SKILL.md`](library/skills/productivity/nano-pdf/SKILL.md)

### 62. notion

Manages Notion pages and databases through the ntn command or direct HTTP. Covers Markdown content and the choice of interface by environment.

Platforms Linux, macOS, Windows · Environment variables `NOTION_API_KEY` · Version 2.0.0

[`library/skills/productivity/notion/SKILL.md`](library/skills/productivity/notion/SKILL.md)

### 63. ocr-and-documents

Chooses a text extraction path for a URL, digital PDF or scanned document. Compares lightweight extraction with more involved layout recovery and OCR.

Platforms Linux, macOS, Windows · Version 2.3.0

[`library/skills/productivity/ocr-and-documents/SKILL.md`](library/skills/productivity/ocr-and-documents/SKILL.md)

### 64. pdf

Creates and combines PDFs, rearranges pages, fills forms and applies watermarks or document protection. Includes verification and points to more specialized extraction and editing tools.

Platforms Linux, macOS, Windows · Version 1.0.0

[`library/skills/productivity/pdf/SKILL.md`](library/skills/productivity/pdf/SKILL.md) · See also [101](#101-pdf)

### 65. powerpoint

Creates and edits PowerPoint decks with scripts and slide libraries. Covers templates, speaker notes, slide content and inspection of the rendered presentation.

Platforms Linux, macOS, Windows · Version 2.0.0

[`library/skills/productivity/powerpoint/SKILL.md`](library/skills/productivity/powerpoint/SKILL.md)

### 66. teams-meeting-pipeline

Operates a Teams meeting processing pipeline. Traces summaries back to recordings and transcripts, replays jobs and diagnoses Microsoft Graph subscription problems.

Commands `hermes` · Environment variables `MSGRAPH_TENANT_ID`, `MSGRAPH_CLIENT_ID`, `MSGRAPH_CLIENT_SECRET` · Version 1.1.0

[`library/skills/productivity/teams-meeting-pipeline/SKILL.md`](library/skills/productivity/teams-meeting-pipeline/SKILL.md)

### 67. xlsx

Creates and updates Excel or CSV files. Covers formulas, recalculation, formatting and inspecting output for spreadsheet errors.

Platforms Linux, macOS, Windows · Version 1.0.0

[`library/skills/productivity/xlsx/SKILL.md`](library/skills/productivity/xlsx/SKILL.md) · See also [107](#107-xlsx)

## Research and knowledge management

### 68. arxiv

Builds arXiv queries by keyword, author, subject or identifier. Covers sorting, pagination and retrieval of specific paper records.

Platforms Linux, macOS, Windows · Version 1.0.0

[`library/skills/research/arxiv/SKILL.md`](library/skills/research/arxiv/SKILL.md)

### 69. blogwatcher

Adds blogs and RSS or Atom feeds to a watch list, scans for updates and tracks unread items using the command-line client.

Platforms Linux, macOS, Windows · Commands `blogwatcher-cli` · Version 2.0.0

[`library/skills/research/blogwatcher/SKILL.md`](library/skills/research/blogwatcher/SKILL.md)

### 70. llm-wiki

Maintains an interlinked Markdown knowledge base. Separates original sources from synthesized pages and operating rules, and describes how to resume an existing wiki.

Platforms Linux, macOS, Windows · Version 2.1.0

[`library/skills/research/llm-wiki/SKILL.md`](library/skills/research/llm-wiki/SKILL.md)

### 71. polymarket

Looks up prediction markets, quoted prices, order books and historical data. Explains the roles of several public APIs and how to interpret their responses.

Platforms Linux, macOS, Windows · Version 1.0.0

[`library/skills/research/polymarket/SKILL.md`](library/skills/research/polymarket/SKILL.md)

### 72. research-paper-writing

Guides an ML paper from literature review and experiment design through writing, figures and submission. Includes venue-specific preparation and citation checks.

Platforms Linux, macOS · Dependencies `semanticscholar`, `arxiv`, `habanero`, `requests`, `scipy`, `numpy`, `matplotlib`, `SciencePlots` · Version 1.1.0

[`library/skills/research/research-paper-writing/SKILL.md`](library/skills/research/research-paper-writing/SKILL.md)

## Home automation and social media

### 73. openhue

Discovers and controls Philips Hue lights, rooms and scenes through OpenHue. Covers applying common lighting presets.

Platforms Linux, macOS, Windows · Commands `openhue` · Version 1.0.1

[`library/skills/smart-home/openhue/SKILL.md`](library/skills/smart-home/openhue/SKILL.md)

### 74. xurl

Uses the xurl CLI to search posts, manage media, publish updates or exchange direct messages on X. Documents account setup and handling of credentials.

Platforms Linux, macOS · Commands `xurl` · Version 1.1.3

[`library/skills/social-media/xurl/SKILL.md`](library/skills/social-media/xurl/SKILL.md)

## Software development and debugging

### 75. dogfood

Explores a web application as a user would, records reproducible problems and prepares a report with supporting evidence.

Platforms Linux, macOS, Windows · Version 1.0.0

[`library/skills/software-development/dogfood/SKILL.md`](library/skills/software-development/dogfood/SKILL.md)

### 76. hermes-agent-skill-authoring

Authors skills for the Hermes repository. Covers required metadata, size limits, matching nearby package structure and keeping the instructions useful at invocation time.

Platforms Linux, macOS, Windows · Version 1.1.0

[`library/skills/software-development/hermes-agent-skill-authoring/SKILL.md`](library/skills/software-development/hermes-agent-skill-authoring/SKILL.md)

### 77. inspecting-hermes-desktop-dom

Inspects the running Hermes desktop application through the Chrome DevTools Protocol. Especially useful for determining which CSS rule actually controls an element.

Platforms Linux, macOS, Windows · Version 1.0.0

[`library/skills/software-development/inspecting-hermes-desktop-dom/SKILL.md`](library/skills/software-development/inspecting-hermes-desktop-dom/SKILL.md)

### 78. node-inspect-debugger

Debugs Node.js with the inspector REPL or DevTools Protocol. Covers attaching to a process, breakpoints, stepping and examining runtime state.

Platforms Linux, macOS, Windows · Version 1.0.0

[`library/skills/software-development/node-inspect-debugger/SKILL.md`](library/skills/software-development/node-inspect-debugger/SKILL.md)

### 79. plan

Produces a Markdown implementation plan under .hermes/plans/ and stops at the planning stage. Describes how much detail to include for different scopes.

Platforms Linux, macOS, Windows · Version 2.0.0

[`library/skills/software-development/plan/SKILL.md`](library/skills/software-development/plan/SKILL.md)

### 80. python-debugpy

Chooses between local pdb inspection and a debugpy session. Gives recipes for breakpoints, launching a script and connecting a debugger.

Platforms Linux, macOS · Version 1.0.0

[`library/skills/software-development/python-debugpy/SKILL.md`](library/skills/software-development/python-debugpy/SKILL.md)

### 81. requesting-code-review

Runs a pre-commit verification sequence with a static scan, baseline tests, linting and independent review. Includes a fix-and-recheck loop.

Platforms Linux, macOS, Windows · Version 2.0.0

[`library/skills/software-development/requesting-code-review/SKILL.md`](library/skills/software-development/requesting-code-review/SKILL.md) · See also [131](#131-requesting-code-review)

### 82. simplify-code

Splits recent code changes across four parallel review perspectives, consolidates the findings and applies selected simplifications.

Platforms Linux, macOS, Windows · Version 1.1.0

[`library/skills/software-development/simplify-code/SKILL.md`](library/skills/software-development/simplify-code/SKILL.md)

### 83. spike

Tests a specific uncertainty with a disposable experiment. Defines what evidence would validate the idea and records a verdict before committing to a larger build.

Platforms Linux, macOS, Windows · Version 1.0.0

[`library/skills/software-development/spike/SKILL.md`](library/skills/software-development/spike/SKILL.md)

### 84. systematic-debugging

Investigates failures in four phases. Emphasizes collecting evidence, comparing with working examples and testing a single explanation before changing the implementation.

Platforms Linux, macOS, Windows · Version 1.1.0

[`library/skills/software-development/systematic-debugging/SKILL.md`](library/skills/software-development/systematic-debugging/SKILL.md) · See also [133](#133-systematic-debugging)

### 85. test-driven-development

Develops one behavior at a time through a failing test, a minimal passing change and refactoring. Warns against writing an entire layer of tests before any implementation.

Platforms Linux, macOS, Windows · Version 1.1.0

[`library/skills/software-development/test-driven-development/SKILL.md`](library/skills/software-development/test-driven-development/SKILL.md) · See also [134](#134-test-driven-development)

## Synced Claude skills

### 86. algorithmic-art

Develops a generative art concept, implements it with seeded randomness in p5.js and exposes parameters so the result can be reproduced and explored.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/algorithmic-art/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/algorithmic-art/SKILL.md)

### 87. brand-guidelines

Applies Anthropic’s documented color palette and typography to an artifact. Includes details on font choices and consistent use of accent colors.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/brand-guidelines/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/brand-guidelines/SKILL.md)

### 88. built-in-browser

Explains how to use Claude’s embedded browser pane. Covers what the user can see, persistent sign-ins, tab management and loading the correct browser controls.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/built-in-browser/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/built-in-browser/SKILL.md)

### 89. canvas-design

Develops a visual concept and renders a designed composition as PNG or PDF. Covers typography, spatial arrangement and extending the design across pages.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/canvas-design/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/canvas-design/SKILL.md)

### 90. chrome-browser

Operates the Claude in Chrome extension. Covers identifying the right tab, site permissions, starting a browser session and recording interactions.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/chrome-browser/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/chrome-browser/SKILL.md)

### 91. computer-use

Routes desktop requests among the tools exposed by Claude. Explains app selection, background interaction and the distinction between the user’s filesystem and the agent’s workspace.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/computer-use/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/computer-use/SKILL.md) · See also [15](#15-computer-use)

### 92. deep-research

Plans a multi-source investigation, gathers evidence and assembles a research answer. Intended for questions that require synthesis across several sources.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/deep-research/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/deep-research/SKILL.md)

### 93. doc-coauthoring

Coauthors a proposal, specification or other document in three stages. Gathers context, refines sections with the author and tests comprehension from a fresh reader’s perspective.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/doc-coauthoring/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/doc-coauthoring/SKILL.md)

### 94. docs

Directs editable, shareable document work to the host’s Docs or Pages connector. Defers operational details to that connector and covers what to report when it is unavailable.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/docs/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/docs/SKILL.md)

### 95. docx

Handles Word files as both inputs and deliverables. Covers creation, editing existing XML, comments, tracked revisions and verification of the final document.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/docx/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/docx/SKILL.md) · See also [58](#58-docx)

### 96. google-workspace

Works through Google Drive, Docs, Sheets and Slides connectors. Explains how to preserve the original file, select the correct API and load application-specific editing references.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/google-workspace/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/google-workspace/SKILL.md) · See also [59](#59-google-workspace)

### 97. import-memory

Converts an export from another assistant into an organized set of memories for Claude. Covers category ordering, review and handling ambiguous or incomplete records.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/import-memory/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/import-memory/SKILL.md)

### 98. internal-comms

Selects an internal communication format and loads the relevant examples. Useful for status updates, leadership reports, announcements, FAQs and incident summaries.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/internal-comms/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/internal-comms/SKILL.md)

### 99. mcp-builder

Designs an MCP server around tasks an agent needs to perform. Covers tool interfaces, implementation choices, testing and evaluation of the resulting integration.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/mcp-builder/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/mcp-builder/SKILL.md)

### 100. morning

Collects and prioritizes information for a personalized morning brief, renders it as HTML and verifies the result. Also describes configuring recurring delivery in a supported host.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/morning/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/morning/SKILL.md)

### 101. pdf

Handles PDF reading, creation, conversion and page operations with Python libraries and command-line tools. Routes form work and advanced operations to supporting references.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/pdf/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/pdf/SKILL.md) · See also [64](#64-pdf)

### 102. pptx

Works with PowerPoint decks and templates as inputs or outputs. Covers slide sequencing, visual composition, editing an existing deck and checking rendered slides.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/pptx/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/pptx/SKILL.md)

### 103. skill-creator

Builds or revises a skill through example tasks, trial runs and evaluation of outputs. Adds a feedback and measurement cycle to the authoring process.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/skill-creator/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/skill-creator/SKILL.md) · See also [21](#21-skill-creator)

### 104. slack-gif-creator

Creates short animated GIFs sized for Slack. Covers drawing frames, timing motion and optimizing the output against size and playback constraints.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/slack-gif-creator/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/slack-gif-creator/SKILL.md)

### 105. theme-factory

Applies a coordinated color and typography theme to slides, documents or web artifacts. Includes a gallery of existing themes and guidance for creating a custom one.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/theme-factory/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/theme-factory/SKILL.md)

### 106. web-artifacts-builder

Builds multi-component interactive HTML artifacts for Claude. Includes frontend setup, component choices and bundling the result for delivery.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/web-artifacts-builder/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/web-artifacts-builder/SKILL.md)

### 107. xlsx

Handles spreadsheet-centered requests including cleanup, formula creation, formatting and conversion. Explains formula selection, recalculation and checks before delivery.

[`library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/xlsx/SKILL.md`](library/skills/synced/78df424d-b7a1-4757-93a9-7229f23b233d_22807c24-f87f-49c5-a5c0-2e8a0839c131/xlsx/SKILL.md) · See also [67](#67-xlsx)

## BEAM, technical assessment and frontend design

### 108. beam-style-rules

Reviews Elixir and OTP design through behaviours, protocols, supervision trees and structs. Explains failure handling and the division of responsibilities among processes.

[`library/extensions/beam-style-guard/skills/beam-style-rules/SKILL.md`](library/extensions/beam-style-guard/skills/beam-style-rules/SKILL.md)

### 109. forensic-analysis

Produces a technical assessment of an inherited codebase. Reconstructs architecture and operations, records security and quality issues and ranks improvements in a roadmap.

[`library/extensions/codebase-forensics/skills/forensic-analysis/SKILL.md`](library/extensions/codebase-forensics/skills/forensic-analysis/SKILL.md)

### 110. frontend-design

Develops a visual direction grounded in the product and its audience. Covers planning the interface, implementing the design and reviewing it against the brief.

[`library/extensions/frontend-design/skills/frontend-design/SKILL.md`](library/extensions/frontend-design/skills/frontend-design/SKILL.md)

## Claude plugin development

### 111. agent-development

Defines a Claude plugin agent through its metadata, invocation examples and system prompt. Explains how to make the agent’s scope and triggering conditions precise.

Version 0.1.0

[`library/extensions/plugin-dev/skills/agent-development/SKILL.md`](library/extensions/plugin-dev/skills/agent-development/SKILL.md)

### 112. command-development

Creates plugin slash commands from Markdown and front matter. Covers arguments, file references, shell integration and how the command receives context.

Version 0.2.0

[`library/extensions/plugin-dev/skills/command-development/SKILL.md`](library/extensions/plugin-dev/skills/command-development/SKILL.md)

### 113. hook-development

Defines handlers for Claude plugin lifecycle events. Documents configuration formats, event inputs, return values and when to use different types of hook.

Version 0.1.0

[`library/extensions/plugin-dev/skills/hook-development/SKILL.md`](library/extensions/plugin-dev/skills/hook-development/SKILL.md)

### 114. mcp-integration

Connects an existing MCP server to a Claude plugin. Covers transport selection, environment expansion, tool naming and plugin-relative configuration.

Version 0.1.0

[`library/extensions/plugin-dev/skills/mcp-integration/SKILL.md`](library/extensions/plugin-dev/skills/mcp-integration/SKILL.md)

### 115. plugin-settings

Stores plugin-specific preferences in local Markdown files with structured front matter. Shows how commands and hooks can read those settings.

Version 0.1.0

[`library/extensions/plugin-dev/skills/plugin-settings/SKILL.md`](library/extensions/plugin-dev/skills/plugin-settings/SKILL.md)

### 116. plugin-structure

Organizes a plugin around its manifest and component directories. Covers naming, discovery and portable paths for commands, agents, hooks and related files.

Version 0.1.0

[`library/extensions/plugin-dev/skills/plugin-structure/SKILL.md`](library/extensions/plugin-dev/skills/plugin-structure/SKILL.md)

### 117. skill-development

Authors a skill inside a Claude plugin. Explains trigger descriptions, incremental loading of reference material and packaging of examples or scripts.

Version 0.1.0

[`library/extensions/plugin-dev/skills/skill-development/SKILL.md`](library/extensions/plugin-dev/skills/skill-development/SKILL.md)

## Ponytail simplification tools

### 118. ponytail

Applies a persistent preference for the simplest adequate solution. Walks through removing unnecessary work, reusing existing facilities and recognizing cases where shortcuts are inappropriate.

[`library/extensions/ponytail/skills/ponytail/SKILL.md`](library/extensions/ponytail/skills/ponytail/SKILL.md) · See also [145](#145-ponytail)

### 119. ponytail-audit

Scans an entire repository for unnecessary abstractions, duplicate functionality and unused flexibility. Orders recommendations by the amount of work or code they could remove.

[`library/extensions/ponytail/skills/ponytail-audit/SKILL.md`](library/extensions/ponytail/skills/ponytail-audit/SKILL.md) · See also [140](#140-ponytail-audit)

### 120. ponytail-debt

Collects intentional shortcuts recorded with ponytail comments. Produces a debt ledger that makes deferred decisions visible for later review.

[`library/extensions/ponytail/skills/ponytail-debt/SKILL.md`](library/extensions/ponytail/skills/ponytail-debt/SKILL.md) · See also [141](#141-ponytail-debt)

### 121. ponytail-gain

Displays published benchmark medians for code volume, cost and speed. The figures describe the benchmark sample and do not measure the current repository.

[`library/extensions/ponytail/skills/ponytail-gain/SKILL.md`](library/extensions/ponytail/skills/ponytail-gain/SKILL.md) · See also [142](#142-ponytail-gain)

### 122. ponytail-help

Shows the available Ponytail modes and commands, including changing intensity, deactivation and configuration. Intended as a one-time reference.

[`library/extensions/ponytail/skills/ponytail-help/SKILL.md`](library/extensions/ponytail/skills/ponytail-help/SKILL.md) · See also [143](#143-ponytail-help)

### 123. ponytail-review

Reviews a diff for over-engineering. Tags opportunities to delete, simplify or reuse an existing facility and explains the proposed replacement.

[`library/extensions/ponytail/skills/ponytail-review/SKILL.md`](library/extensions/ponytail/skills/ponytail-review/SKILL.md) · See also [144](#144-ponytail-review)

## Session wrap

### 124. wrap

Summarizes completed work and outstanding tasks, saves resumption context and appends to a session log. The preserved plugin expects native session paths.

[`library/extensions/session-wrap/skills/wrap/SKILL.md`](library/extensions/session-wrap/skills/wrap/SKILL.md)

## Superpowers development workflows

### 125. brainstorming

Clarifies a creative or feature request through discussion. Identifies uncertainties, compares design choices and records an agreed scope before implementation.

[`library/extensions/superpowers/skills/brainstorming/SKILL.md`](library/extensions/superpowers/skills/brainstorming/SKILL.md)

### 126. diagnosing-superpowers

Reconstructs a problematic Superpowers session from the user’s account and transcript evidence. Separates observed events from speculation about the cause.

[`library/extensions/superpowers/skills/diagnosing-superpowers/SKILL.md`](library/extensions/superpowers/skills/diagnosing-superpowers/SKILL.md)

### 127. dispatching-parallel-agents

Identifies independent problems suitable for simultaneous investigation. Defines a focused assignment for each worker and describes how to integrate results.

[`library/extensions/superpowers/skills/dispatching-parallel-agents/SKILL.md`](library/extensions/superpowers/skills/dispatching-parallel-agents/SKILL.md)

### 128. executing-plans

Executes a written implementation plan in the current session. Reviews the plan first, works through tasks, runs checks and stops when a blocker invalidates the plan.

[`library/extensions/superpowers/skills/executing-plans/SKILL.md`](library/extensions/superpowers/skills/executing-plans/SKILL.md)

### 129. finishing-a-development-branch

Checks the completed branch, identifies the base and presents integration options. Covers merging, opening a pull request, retaining the branch or discarding work with confirmation.

[`library/extensions/superpowers/skills/finishing-a-development-branch/SKILL.md`](library/extensions/superpowers/skills/finishing-a-development-branch/SKILL.md)

### 130. receiving-code-review

Evaluates incoming review comments against the code and requirements. Covers resolving ambiguity, verifying suggested fixes and explaining technical disagreements.

[`library/extensions/superpowers/skills/receiving-code-review/SKILL.md`](library/extensions/superpowers/skills/receiving-code-review/SKILL.md)

### 131. requesting-code-review

Prepares a review request around a specific change range and its requirements. Covers briefing a reviewer, interpreting findings and resolving issues before integration.

[`library/extensions/superpowers/skills/requesting-code-review/SKILL.md`](library/extensions/superpowers/skills/requesting-code-review/SKILL.md) · See also [81](#81-requesting-code-review)

### 132. subagent-driven-development

Assigns separate implementation tasks to fresh workers and reviews each result for specification compliance and code quality before proceeding.

[`library/extensions/superpowers/skills/subagent-driven-development/SKILL.md`](library/extensions/superpowers/skills/subagent-driven-development/SKILL.md)

### 133. systematic-debugging

Traces a bug or failing test through root-cause investigation, pattern comparison, hypothesis testing and implementation. Includes guidance for repeated failed fixes.

[`library/extensions/superpowers/skills/systematic-debugging/SKILL.md`](library/extensions/superpowers/skills/systematic-debugging/SKILL.md) · See also [84](#84-systematic-debugging)

### 134. test-driven-development

Uses the red, green and refactor cycle for features and bug fixes. Explains what constitutes a useful failing test and when a minimal implementation is sufficient.

[`library/extensions/superpowers/skills/test-driven-development/SKILL.md`](library/extensions/superpowers/skills/test-driven-development/SKILL.md) · See also [85](#85-test-driven-development)

### 135. using-git-worktrees

Checks whether the session is already isolated, chooses a worktree location if needed and verifies setup and baseline tests before development.

[`library/extensions/superpowers/skills/using-git-worktrees/SKILL.md`](library/extensions/superpowers/skills/using-git-worktrees/SKILL.md)

### 136. using-superpowers

Explains how the Superpowers collection expects a host to discover, prioritize and invoke skills. Includes platform adaptation and precedence of user instructions.

[`library/extensions/superpowers/skills/using-superpowers/SKILL.md`](library/extensions/superpowers/skills/using-superpowers/SKILL.md)

### 137. verification-before-completion

Requires fresh verification evidence before reporting completion. Matches claims to commands and checks actual output and exit status for failures.

[`library/extensions/superpowers/skills/verification-before-completion/SKILL.md`](library/extensions/superpowers/skills/verification-before-completion/SKILL.md)

### 138. writing-plans

Turns an agreed specification into a concrete implementation plan. Defines file responsibilities, sizes tasks and includes commands and expected verification results.

[`library/extensions/superpowers/skills/writing-plans/SKILL.md`](library/extensions/superpowers/skills/writing-plans/SKILL.md)

### 139. writing-skills

Applies test-driven development to skill authoring. Exercises scenarios before and after revising instructions to expose ambiguities and check that the skill changes behavior.

[`library/extensions/superpowers/skills/writing-skills/SKILL.md`](library/extensions/superpowers/skills/writing-skills/SKILL.md)

## OpenClaw variants outside the catalog

### 140. ponytail-audit

OpenClaw packaging of the repository-wide simplification audit. Ranks removal and replacement opportunities using the same review tags as its diff-oriented counterpart.

[`library/extensions/ponytail/.openclaw/skills/ponytail-audit/SKILL.md`](library/extensions/ponytail/.openclaw/skills/ponytail-audit/SKILL.md) · See also [119](#119-ponytail-audit)

### 141. ponytail-debt

OpenClaw packaging of the deferred-work inventory. Extracts marked shortcuts into a ledger with their source locations.

[`library/extensions/ponytail/.openclaw/skills/ponytail-debt/SKILL.md`](library/extensions/ponytail/.openclaw/skills/ponytail-debt/SKILL.md) · See also [120](#120-ponytail-debt)

### 142. ponytail-gain

OpenClaw packaging of the benchmark summary. Reports published measurements and their limitations without measuring the local project.

[`library/extensions/ponytail/.openclaw/skills/ponytail-gain/SKILL.md`](library/extensions/ponytail/.openclaw/skills/ponytail-gain/SKILL.md) · See also [121](#121-ponytail-gain)

### 143. ponytail-help

OpenClaw packaging of the one-time command reference. Lists modes, configuration and deactivation controls.

[`library/extensions/ponytail/.openclaw/skills/ponytail-help/SKILL.md`](library/extensions/ponytail/.openclaw/skills/ponytail-help/SKILL.md) · See also [122](#122-ponytail-help)

### 144. ponytail-review

OpenClaw packaging of the change-focused simplification review. Classifies needless code and proposes smaller replacements.

[`library/extensions/ponytail/.openclaw/skills/ponytail-review/SKILL.md`](library/extensions/ponytail/.openclaw/skills/ponytail-review/SKILL.md) · See also [123](#123-ponytail-review)

### 145. ponytail

OpenClaw packaging of the main simplicity policy. Covers persistent mode, intensity, use of standard facilities and boundaries on shortcuts.

[`library/extensions/ponytail/.openclaw/skills/ponytail/SKILL.md`](library/extensions/ponytail/.openclaw/skills/ponytail/SKILL.md) · See also [118](#118-ponytail)

## Related files outside the package count

- [Caveman benchmark](library/extensions/ponytail/benchmarks/arms/caveman-SKILL.md) is a comparison prompt used by Ponytail benchmarks. It describes several levels of compressed English and classical Chinese phrasing for reducing response length.
- [Historical rule classes](provenance/tracked/rule-classes-SKILL.md) preserves the earlier Claude convention for distinguishing facts, preferences and corrections. See [entry 2](#2-claude-md-rule-classes) for the shared version.
