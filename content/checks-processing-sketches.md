---
id: checks-processing-sketches
title: processing-sketches: checkers and rules
aliases: [processing-sketches checks, sketches gate]
kind: decision
project: processing-sketches
status: active
fed_by: []
feeds: []
sources: [processing-sketches:tools/quality_gate.sh, processing-sketches:pipeline-check.toml, processing-sketches:.github/workflows/quality-gate.yml]
reviewed: 2026-12-14T16:23Z
---

## What it is
These are the checkers of [[processing-sketches]], a folder of drawings written for the Processing environment ([[drachenkurve]] and [[drachenfraktal]]). It is the smallest project.

## What it does
The gate does two things: every sketch folder `name/` must contain `name/name.pde` (the file Processing expects), and no file under a `build/` folder, at any depth (the pattern `(^|/)build/`), may be tracked by git. Until 2026-12-14 the pattern was `/build/`, which missed a tracked file in a top-level `build/` folder; the monthly review of that day found it, reproduced it in a scratch repository (the gate passed with `build/out.class` tracked) and fixed it (the gate now fails, and passes once the file is untracked). The gate is static: it never compiles or runs a sketch ([[processing-sketches]] lists this as technical debt, issue 1, priority P3). Limits: the gate at most 300 seconds. There is no test suite, no requirement list and no mutation check.

## How it does it
CI (continuous integration) runs `pipeline-check --mode ci` (20 minutes at most); `pipeline-check.toml` names the repository and the required job `gate`, and the wiki records the protection as active ([[maintenance-pipeline]]). The repository is public. Read with `gh` on 2026-12-14: `main` is protected with the required check `gate`, and the rule is not enforced for the owner (administrator). The review of that day pushed its commit (`6ee96f6`) straight to `main`, and GitHub reported that it bypassed the required check; the CI run on that commit (number 49333525882) then succeeded. [[pipeline-check]] v0.8.0 reported six checks ok (gate, architecture imports, ShellCheck, gate duration, last CI run green, branch protection), 0 failures and 0 warnings. Not proven: that the sketches still draw, because `processing-java` (Processing's command-line runner) is not installed.

## Where it sits in the pipeline
It is a layer-3 page of [[code-security-pipeline]]: the shared ideas are in [[quality-gate-explained]] and the whole list is in [[checker-catalog]].

## Who receives its output
Readers who need to know what protects this project, and the session that changes it.
