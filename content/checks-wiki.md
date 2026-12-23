---
id: checks-wiki
title: Wiki: checkers and rules
aliases: [wiki checks, wiki gate]
kind: decision
project: wiki
status: active
fed_by: []
feeds: []
sources: [wiki:tools/quality_gate.sh, wiki:pipeline-check.toml, wiki:CLAUDE.md, wiki:docs/REQUIREMENTS.md, wiki:.github/workflows/quality-gate.yml, wiki:server/test/map_css_test.exs]
reviewed: 2026-12-23T17:22Z
---

## What it is
These are the checkers of the [[wiki]], the site you are reading. It is written in Elixir (back end) and Elm (front end), and it is the project with the most content rules.

## What it does
The gate has five steps: (1) Elixir tests (checker, build, staleness, hook, publish, login gate, decoy); (2) Elm tests and an optimized Elm build; (3) requirement traceability with the committed matrix; (4) `wiki check` on the real content, after comparing the privacy-pattern file with the one in workflow-memory; (5) fitness limits: at most 800 lines per Elixir or Elm program file (test files are not counted), the compressed Elm bundle (`app.js`) at most 200,000 bytes, the gate at most 1200 seconds. Since 2026-12-22 the file-length limit only warns and does not fail the gate ([[code-structure-guideline]]).

`wiki check` ([[wiki-check]]) enforces: required header fields and five sections on every page; links and the symmetry of `fed_by` and `feeds`; orphan pages; the privacy scan ([[security-layers]]); promotion of a function mentioned by two pages to its own page; a `reviewed` time that is not in the future; sources that exist; acronym spelled out at first use; `Steps` on skill pages; the complete `SKILL.md` copy with its SHA-256 (Secure Hash Algorithm 256) fingerprint on skill pages; a Flow chart on actor, project, process and skill pages; Architecture and Engineering practices on project pages, and Architecture on program pages; valid values for kind, status, project and dates; on the laptop, that the memory entries a page names exist; and English only (a translation file such as `<id>.de.md` is refused). The access rules AU-1 to AU-6 and DC-1 are tests in `server/test/router_test.exs` and `decoy_test.exs`.

The stylesheet regression test in `server/test/map_css_test.exs` checks MP-10: globe labels must not override the map's text-selection blocking or use a text cursor. It is part of the Elixir test step.

## How it does it
CI (continuous integration) runs the gate in `ci` mode, which skips the checks that need other private repositories ([[wiki-quality-gate]]). The job `gate` is a required check on `main`. Its GitHub actions moved on 2026-12-14 to versions that run on Node 24 (checkout v7, setup-node v7, cache v6, upload-artifact v7; before, version 4 on the deprecated Node 20), and the same commit's run was green. As of that date the gate ran 123 Elixir tests and 193 Elm tests, all passing (checked again by running them on 2026-12-14); `mix test --cover` measured 88.03 % line coverage before the hold-input tests were added, below the 90 % threshold, which is not part of the gate (debt issue 7, with the rule that the test scratch folder in `server/test/support/content_case.ex` is made by hand and not checked). Publishing uses `wiki publish`, which refuses on any `wiki check` problem ([[wiki-cli]]).

## Where it sits in the pipeline
It is a layer-3 page of [[code-security-pipeline]]: the shared ideas are in [[quality-gate-explained]] and the whole list is in [[checker-catalog]].

## Who receives its output
Readers who need to know what protects this project, and the session that changes it.

The regressions in `server/test/sync_sources_test.exs` check ST-7: repeated cloud-sync metadata writes must not reopen a reviewed page, while real changes, removals and invalid metadata remain visible.
