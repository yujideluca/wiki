---
id: wiki-quality-gate
title: Wiki quality gate
aliases: [wiki gate]
kind: script
project: wiki
status: active
location: wiki:tools/quality_gate.sh
fed_by: [template-quality-gate, wiki-requirements]
feeds: [github]
sources: [wiki:tools/quality_gate.sh, wiki:.github/workflows/quality-gate.yml, wiki:pipeline-check.toml, wiki:server/test/support/stamp_writer.exs]
reviewed: 2026-12-23T04:26Z
---

## What it is
The quality gate is the wiki's one definition of "passing", derived from the [[template-quality-gate]]. CI (continuous integration, the automatic checks on GitHub) runs the same script.

## What it does
It runs five steps. (1) The Elixir tests (`mix test`: checker, build, staleness, hook, publish, login gate, decoy). (2) The Elm tests (`elm-test`) and an optimized Elm build. (3) Requirement traceability ([[check-traceability]]), which also fails when the regenerated `docs/TRACEABILITY.md` differs from the committed one. (4) `wiki check` on the real content, after comparing the privacy patterns file `server/priv/privacy-patterns.tsv` with the copy in workflow-memory (on the laptop). (5) Fitness checks, limits that keep the project healthy: the limits in `pipeline-check.toml`, measured by [[pipeline-check]] (shellcheck, a checker for shell scripts; the gate under 1200 seconds; and a warning, which does not fail the gate, for a program file over 800 lines, test files not counted), and the optimized app bundle at most 200,000 bytes compressed.

## How it does it
It is a [Bash](https://www.gnu.org/software/bash/) script. On GitHub it runs `wiki check` without `--local`, because the other private repositories are not visible there. The GitHub workflow `.github/workflows/quality-gate.yml` uses the actions `checkout` v7, `setup-node` v7, `cache` v6 and `upload-artifact` v7 (since 2026-12-14; before, version 4, which runs on Node 20, a JavaScript runtime GitHub has deprecated; these versions run on Node 24). The gate script it runs did not change.

## Where it sits in the pipeline
Before publishing code changes and on every push.

## Who receives its output
[[github]] (the CI result).

## Notes
The state-writer regression uses `server/test/support/stamp_writer.exs`: two independent Elixir runtimes each write 20,000 publication timestamps through the real module. It checks that concurrent assistant processes finish without a rename collision, leave a valid timestamp and leave no temporary files. This fixture belongs to the quality gate rather than being an undocumented new program. Coverage measurement is separate: the standard gate runs tests without changing Mix's default coverage threshold.
