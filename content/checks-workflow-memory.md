---
id: checks-workflow-memory
title: workflow-memory: checkers and rules
aliases: [memory checks, mem checks]
kind: decision
project: workflow-memory
status: active
fed_by: []
feeds: []
sources: [workflow-memory:tests, workflow-memory:tools/hooks/pre-push, workflow-memory:tools/pipeline-check.sh, workflow-memory:tests/__init__.py, workflow-memory:tests/test_hermetic.py, workflow-memory:tools/quality_gate.sh, workflow-memory:pipeline-check.toml, workflow-memory:.github/workflows/mem.yml, workflow-memory:.github/workflows/quality-gate.yml, workflow-memory:mem/validate.py, workflow-memory:docs/adr, workflow-memory:tests/test_tags.py]
reviewed: 2026-12-23T04:26Z
---

## What it is
These are the checkers of [[workflow-memory]], the shared memory of Giovanni's assistants. It stores events (records that something was decided or learned) as files and derives views from them.

## What it does
The gate has two steps: the unit tests (`python3 -m unittest discover`, eleven test files, among them `test_repo_sync.py` for [[repo-sync-hook]]; the test package drops git's repository-location variables such as `GIT_DIR` first, and `test_hermetic.py` proves that a leaked `GIT_DIR` cannot reach another repository, after the 2026-11-07 incident described in [[pipeline-check]]) and `pipeline-check --measure-only`. Limits: no Python file over 400 lines in `mem`, `bin` and `scripts`, the gate at most 300 seconds. The content rules live in the code: every new event passes the validator in `mem/validate.py`, which checks the schema, clamps timestamps that lie in the future and applies the shared privacy patterns; an event that fails is moved to `quarantine/` with a `.reason` note ([[mem-validator]]). The invariant 'an event file is never edited in place' (ADR-0002 (an architecture decision record)) is a CI (continuous integration) job named `append-only`. `tests/test_tags.py` checks the rule tags, including that the start-up output of the real memory stays under 1,900 characters and that no rule written by Giovanni lacks a tag. The test files in `tests/` (231 tests on 2026-12-14; 217 before that day's bug-finding review): `test_core.py` (the fold and the brief), `test_extras.py` (feedback, evidence, ownership, claims, harvesting, search, rules), `test_system.py` (event files, validation, views, promotion, hooks, sync, install and whole command-line flows), `test_pendency.py` (open items), `test_tags.py` (rule tags and the router), `test_sync_views.py` (sync with locally rebuilt views), `test_bughunt.py` (cases from the bug-finding review in `docs/TESTES-AUTOMATIZADOS.md`; the review of 2026-12-14 added tests for encrypted entries that cannot be read (a plain-text file marked as encrypted, a token made with another key, a damaged or empty token: each shows the fixed placeholder, never a crash), for the length limits of a briefing line (ADR-0010), for an empty or bare `#` reference given to a command that acts on one entry, and for the search index closing its database ([[mem-search]])) and `test_hermetic.py`. On the laptop, `tools/hooks/pre-push` (enabled once per clone with `git config core.hooksPath tools/hooks`) runs `tools/pipeline-check.sh --pre-push`, the runner that builds and starts the pinned [[pipeline-check]] version. Since 2026-11-18 `tests/test_seal.py` checks the private entries: the plain text never reaches a file or a view, a reader without the key gets a valid entry, and nothing private is written when the key is missing. `tests/test_target.py` (also 2026-11-18) checks that a command acting on one entry (`mem forget`, `done`, `archive`, `reopen`, `claim`, `feedback`) is refused when its reference names no entry or several ([[mem]]). Since 2026-12-22 the file-length limit only warns and does not fail the gate ([[code-structure-guideline]]). The pinned `pipeline-check` is v0.9.0 since that day, and it searches the code for silent defaults and dropped asserts.

## How it does it
Two workflows exist: `mem.yml` (on every change to events, and daily) tests, quarantines, promotes and rebuilds the views and pushes them to `main`; `quality-gate.yml` runs on changes to the tools and tests. Branch protection is not possible here, because the `mem` job pushes with GitHub's built-in token; `protection_exception` records this and the local pre-push check stands in, guarded by the paths `mem/`, `bin/`, `scripts/`, `tests/`, `tools/`, `docs/`, `.github/` and files whose name starts with `pipeline-check` ([[branch-protection-explained]]). Ten ADRs (architecture decision records, short notes that keep the reasons for a decision), 0001 to 0010, are in [[memory-adrs]]. The monthly architecture review of 2026-12-14 ran `pipeline-check` v0.8.0 and recorded no failure and one accepted warning (`protecao-de-branch`, the branch-protection exception above); its next review is due 2027-01-14. It found two defects, fixed with the test written first (the age shown by [[repo-sync-hook]] and the unclosed database of [[mem-search]]), and opened five open debt items as GitHub issues #4 to #8 in the repository.

## Where it sits in the pipeline
It is a layer-3 page of [[code-security-pipeline]]: the shared ideas are in [[quality-gate-explained]] and the whole list is in [[checker-catalog]].

## Who receives its output
Readers who need to know what protects this project, and the session that changes it.
