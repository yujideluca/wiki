---
id: code-structure-guideline
title: Code structure guideline
aliases: [code rules, fail loud, silent default, default-ok, assert-ok]
kind: decision
project: none
status: active
location: project-template:CLAUDE.md
fed_by: []
feeds: []
sources: [project-template:CLAUDE.md, project-template:pipeline-check.toml, pipeline-check:src/code_rules.rs, pipeline-check:tests/code_rules.rs, pipeline-check:src/fitness.rs, pipeline-check:docs/REQUIREMENTS.md, pipeline-check:DESIGN.md]
reviewed: 2026-12-22T17:45Z
---

## What it is
Four rules about how code is written and divided, for every programming language, decided by [[giovanni]] on 2026-12-22. They are written into the `CLAUDE.md` (the working notes a Claude session reads) of each project.

## What it does
1. **Errors are loud.** A problem that comes from outside the program (a file, the network, a user) is returned as a named error and does not stop the program. A state the program's own code guarantees is checked by an assert (a line that stops the program with a message when its condition is false), and the assert stays on in the shipped program. A failed operation is never replaced by a default value without saying why.
2. **Abstraction comes late.** A general interface is written only when two real users of it exist, or one plus a stand-in used by tests. Similar code is merged at its third occurrence.
3. **Files are divided by meaning.** A file is split when its parts are read and changed separately, not because it is long. The limit on file length only warns.
4. **An unclear structure comes from a trial.** A short throwaway experiment comes first; its code is deleted and its result is one paragraph in `DESIGN.md` (the design document of the project). Every limit in `pipeline-check.toml`, the file with a project's limits, says which damage it prevents.

## How it does it
[[pipeline-check]] version v0.9.0 searches the source text when a project has a `[code_rules]` section. A line with a silent default, such as Rust `unwrap_or_default(` or shell `|| true`, fails unless the same line says `default-ok:` and a reason. A line with an assert that the shipped program drops, such as Rust `debug_assert!`, fails unless it says `assert-ok:` and a measurement as the reason; the program sees only that a reason is there. The check ids in the report are `valor-padrao-silencioso` and `assert-desligavel`. In the two-line forms (for example Python `except:` followed by `pass`) the mark may stand on either line. Forms too common for a text search, such as `??` in JavaScript or `or` in Python, are left to review. Rules 2 and 4 are checked by review only.

On 2026-12-22 the section was switched on in [[pipeline-check]] itself, [[project-template]], [[quizweb]] and [[workflow-memory]]. [[quizapp]], the [[wiki]], [[status-quo]], [[mobile-slicer]] and Ralexandria wait: each has a GitHub Issue with the label `debt` (recorded unfinished work) that counts its findings.

Rejected: one linter (a program that reads code for mistakes) per language, which would be several tools to set up and keep equal.

## Where it sits in the pipeline
It is part of [[code-security-pipeline]]; the program that searches is one step of [[quality-gate-explained]].

## Who receives its output
[[giovanni]] and every Claude session that writes code.
