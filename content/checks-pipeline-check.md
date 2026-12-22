---
id: checks-pipeline-check
title: pipeline-check: checkers and rules
aliases: [pipeline-check checks, checker of the checker]
kind: decision
project: none
status: active
fed_by: []
feeds: []
sources: [pipeline-check:tools/quality_gate.sh, pipeline-check:tools/hooks/pre-push, pipeline-check:pipeline-check.toml, pipeline-check:CLAUDE.md, pipeline-check:.github/workflows/quality-gate.yml, pipeline-check:mutants.py, pipeline-check:tests/dora.rs, pipeline-check:tests/dora_home.rs, pipeline-check:docs/TESTES-AUTOMATIZADOS.md, pipeline-check:docs/adr, pipeline-check:tests/common/mod.rs]
reviewed: 2026-12-22T17:10Z
---

## What it is
These are the checks that guard [[pipeline-check]] itself, the Rust program that measures all the other projects (own repository, `yujideluca/pipeline-check`). The program cannot rely on a pinned copy of itself, so it has the leanest wiring.

## What it does
The gate has three steps, after a first check (step 0, since 2026-11-07) that every test folder deletes itself: tests take their folders from `Scratch` in `tests/common/mod.rs`, which removes the folder when the test ends, also when it fails (set `KEEP_SCRATCH=1` to keep them), and any other `temp_dir()` line fails the gate unless it says `scratch-ok:` and why. Before that, each test built a `/tmp/name-PID` folder by hand and never removed it, and 1,411 folders had piled up ([[tmp-junk]]). The steps: (1) `cargo test`, with test files for end-to-end runs, the pre-push mode, ShellCheck, traceability, the DORA (DevOps Research and Assessment) delivery figures and a bug-hunt set; (2) requirement traceability by running its own `--traceability` over `src` and `tests` (the PC requirements) with the committed matrix; (3) a hand-made mutation check: `mutants.py` plants faults and the gate fails if any one survives. Its principles: the program measures and a skill judges (ADR-0002 (an architecture decision record)), and a tool used by more than one project lives once and is consumed by pinned version (ADR-0003).

## How it does it
The CI (continuous integration) job `gate` runs `tools/quality_gate.sh` directly (30 minutes at most). Since 2026-12-22 its `pipeline-check.toml` has a `[code_rules]` section over `src` ([[code-structure-guideline]]). It sets no fitness limits, no GitHub section and no pre-push guard (an empty guard means every push of `main` is checked). Since 2026-11-18 the repository has its own git hook, `tools/hooks/pre-push`: before `main` is pushed it builds the working copy and runs its own `--pre-push` mode, so the gate also runs on a push made by hand; `main` is not protected on GitHub. It is switched on per clone with `git config core.hooksPath tools/hooks` (done on the laptop). The hook is in the `[shellcheck] extra_files` list of `pipeline-check.toml`, so the gate lints it; it has the traceability and ShellCheck sections. Three ADRs exist in its `docs/adr`.

The delivery figures (requirement PC-6: how often releases ship, how long a change takes to ship, how much work is repair; a wrong number there never fails a run, so it would go unnoticed) are covered by two test files added on 2026-12-14. `tests/dora.rs` (7 tests) builds real throwaway git repositories, one for the release feed and one for the decision log, with commits dated by hand, and checks the edges of the time window (the boundary day counts), the median lead time, the shares, a missing feed or log (the figure is empty, never a failure) and which date cells count as a row (only a 10-character ISO date). `tests/dora_home.rs` (1 test) checks that a feed path starting with `~/` is read from the `HOME` folder; it changes an environment variable, so it sits alone in its own test binary. A mutation run (`cargo-mutants`, a tool that changes the program on purpose to see whether any test notices) over `src/dora.rs` went from 17 surviving changes to 0 of 64. It was run only on that one file: the other files still have open survivors (issue 3 stays open for them), and the 183 s the gate took was measured on a busy laptop. The whole suite then had 80 tests and the hand-made check killed 66 of 66 planted faults. No program defect was found. On 2026-12-22 (version v0.9.0) `tests/code_rules.rs` arrived with the two new checks; the suite has 94 tests and the hand-made check kills 101 of 101 planted faults.

The review of 2026-12-14 proposed, but has not yet turned into issues (waiting for Giovanni): protect `main` on GitHub (the repository is public and has only the local pre-push hook), add the missing sections to `pipeline-check.toml` (GitHub, DORA, a gate time limit), and list the missing source files in section 2 of `DESIGN.md`. Issue 5 (the pre-push hook) looks finished but is still open.

## Where it sits in the pipeline
It is a layer-3 page of [[code-security-pipeline]]: the shared ideas are in [[quality-gate-explained]] and the whole list is in [[checker-catalog]].

## Who receives its output
Readers who need to know what protects this project, and the session that changes it.
