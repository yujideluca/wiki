---
id: checks-project-template
title: project-template: checkers and rules
aliases: [template checks, golden path checks]
kind: decision
project: project-template
status: active
fed_by: []
feeds: []
sources: [project-template:tools/quality_gate.sh, project-template:pipeline-check.toml, project-template:CLAUDE.md, project-template:docs/REQUIREMENTS.md, project-template:DESIGN.md, project-template:docs/TESTES-AUTOMATIZADOS.md]
reviewed: 2026-12-23T04:26Z
---

## What it is
These are the checkers that [[project-template]] gives every new project. They are the baseline from which the other per-project pages differ.

## What it does
The template gate has three steps: a placeholder for build and tests (`TODO`, to be filled), requirement traceability with the committed matrix (the template has one example requirement, `XX-1`), and the fitness limits, ending with the 1200-second gate cap ([[template-quality-gate]]). In its `pipeline-check.toml`, the file-length limit and the GitHub block are commented out as examples. The sections for DORA (DevOps Research and Assessment, delivery figures), the pre-push guard, the traceability folders, ShellCheck (a checker for shell scripts) and, since 2026-12-22, the code rules are switched on. The code rules search `tools/` for silent default values and for asserts (self-checks) that can be switched off. Principles: requirement, then test, then code; framework-free logic; the gate decides; shared tools are consumed by pinned version; decisions are written where the code is; errors are loud (a failure is never silently replaced by a default value); abstraction comes late (a common interface only for two real users); files are split by meaning, not by line count; an unclear structure comes from a throwaway trial ([[code-structure-guideline]]).

## How it does it
On 2026-12-14 the monthly review ran the measuring program on the template in local mode: four checks ok (the gate, the architecture rule, ShellCheck over three scripts and the gate duration), no failure, no warning. The `[github]` block of the template's `pipeline-check.toml` is commented out, so the last continuous integration (CI) run and the branch protection are not checked there. Two weaknesses are open as debt issues: the placeholder gate step 1 passes green with only the `TODO` (so a project that never fills it in still passes), and the 1200-second limit is written in two places (issue #2, priority P3); the runner and the pre-push check lack the lines that put rustup's `cargo` first on the search path (issue #1, priority P2). Both are hypotheses, not reproduced. The template has no tests of its own beyond the example test that keeps the traceability step honest.

A new project copies the folder, fills the placeholders and pins a version in `pipeline-check.version` ([[new-project]]). Two ADRs ship with it: 0001 (record decisions as ADRs) and 0003 (the program measures, a skill judges), leaving 0002 for the technology choice ([[adr-explained]]).

## Where it sits in the pipeline
It is a layer-3 page of [[code-security-pipeline]]: the shared ideas are in [[quality-gate-explained]] and the whole list is in [[checker-catalog]].

## Who receives its output
Readers who need to know what protects this project, and the session that changes it.
