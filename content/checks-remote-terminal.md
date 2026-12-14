---
id: checks-remote-terminal
title: remote-terminal: checkers and rules
aliases: [remote-terminal checks]
kind: decision
project: none
status: active
fed_by: []
feeds: []
sources: [remote-terminal:tools/quality_gate.sh, remote-terminal:pipeline-check.toml, remote-terminal:.github/workflows/quality-gate.yml, remote-terminal:tests/setup-sudo-sandbox.sh, remote-terminal:docs/TESTES-AUTOMATIZADOS.md]
reviewed: 2026-12-14T16:30Z
---

## What it is
These are the checkers of [[remote-terminal]], a small set of shell scripts (notably `setup-sudo.sh`) for reaching the laptop's terminal remotely. It has the lightest gate of the projects with CI (continuous integration).

## What it does
The gate does three things: `bash -n` (a syntax check without running) on every tracked shell script and the pre-push hook; ShellCheck at warning level on `setup-sudo.sh` and its test (skipped with a message when ShellCheck is not installed); and a sandbox test, `tests/setup-sudo-sandbox.sh`, which runs the sudo setup in an isolated folder with stand-ins for apt, sshd, systemctl and tailscale. Since 2026-12-14 it asserts all four lines of the sshd drop-in, that `sshd -t` runs before the service is enabled or restarted, that `tailscaled` is enabled and that `tailscale up` is called: in a mutation check ([[mutation-check]]) of 15 hand-planted faults the old test missed 6 and this one catches all 15. Because of the stand-ins it proves the script's logic only; a real run on a bare machine is open as issue 2 (P2). The test exits 0 with a skip message when bubblewrap (the sandbox tool) is missing; it ran and passed on CI on 2026-12-14, but nothing makes a runner without it fail (named in issue 3, P3). Limits: the gate at most 300 seconds. There is no requirement list and no traceability step.

## How it does it
CI runs `pipeline-check --mode ci` (20 minutes at most). `pipeline-check.toml` names the repository and the required job `gate`. ADRs: none in `docs/adr`; the folder `docs` holds only the bug-finding test record (`docs/TESTES-AUTOMATIZADOS.md`, updated 2026-12-14).

The repository is public (since 2026-10-25) and `main` requires the check `gate`; the rule is not enforced for the owner (read with `gh api` on 2026-12-14). The review of 2026-12-14 pushed each commit to a short branch first and waited for the check. [[pipeline-check]] v0.8.0 (local mode, 2026-12-14): six checks ok (gate, architecture, ShellCheck, gate duration, last CI run, branch protection), 0 failures, 0 warnings. The next review is due 2027-01-14.

## Where it sits in the pipeline
It is a layer-3 page of [[code-security-pipeline]]: the shared ideas are in [[quality-gate-explained]] and the whole list is in [[checker-catalog]].

## Who receives its output
Readers who need to know what protects this project, and the session that changes it.
