---
id: workflow-memory
title: workflow-memory (shared memory)
aliases: [memory, mem repo]
kind: project
project: none
status: active
location: workflow-memory:
fed_by: [claude-code, codex]
feeds: [status-quo, repo-sync-hook]
sources: [workflow-memory:mem/__init__.py, workflow-memory:quarantine, workflow-memory:mem/validate.py, workflow-memory:scripts/calibrate.py, workflow-memory:scripts/migrate_legacy.py, workflow-memory:CLAUDE.md, workflow-memory:mem.json, workflow-memory:.gitignore, workflow-memory:pipeline-check.version, workflow-memory:docs/OPEN-QUESTIONS.md, workflow-memory:docs/TESTES-AUTOMATIZADOS.md, workflow-memory:mem/project.py, workflow-memory:README.md, workflow-memory:docs/DESIGN.md, workflow-memory:mem/sync.py, workflow-memory:AGENTS.md, workflow-memory:scripts/repo_sync.py, workflow-memory:docs/adr]
reviewed: 2027-01-02T00:44Z
---

## What it is
workflow-memory is the shared, long-lived memory of all the Claude assistants Giovanni uses. A Claude chat normally forgets everything when it ends; this project is what lets a preference said once ("answer in the language I wrote in") still apply months later, in a different chat, on a different device. It is a public repository (`yujideluca/workflow-memory`, since 2026-10-25) and lives in `~/dev/workflow-memory`. It has no branch protection on purpose: its `mem` job pushes derived files to `main` and a required check would reject them, so the local pre-push check stands in and `pipeline-check.toml` records the exception ([[maintenance-pipeline]]). It replaced the retired protocol described in [[retired-workflow-pipeline]].

## Flow
trigger t1: Giovanni states a correction or a lasting preference | [[giovanni]]
step s1: Claude Code writes it with mem; the Claude app writes through the connector | [[mem]], [[mem-github-connector]]
step s2: One new file is added to the log and never edited later | [[events-log]]
step s3: GitHub jobs check code and real event data, quarantine invalid events and rebuild the readable views | [[mem-action]], [[memory-views]]
step s4: memory-fold reads the log and works out the current state, the latest ruling wins | [[memory-fold]]
trigger t2: A new chat starts | [[claude-code]]
step s5: The start hook prints the brief | [[hook-session-start]], [[session-brief]]
product p1: Every Claude instance follows the preference in later chats
product p2: A review file waiting for Giovanni | [[memory-views]]

t1 -> s1
s1 -> s2
s2 -> s3
s3 -> s4
s3 -> p2
s4 -> s5
t2 -> s5
s5 -> p1

## Architecture
### Context
person g: Giovanni — states preferences and corrections | [[giovanni]]
external c: Claude Code — reads the brief, writes events | [[claude-code]]
external x: Codex — the same, with its own memory scope | [[codex]]
system w: workflow-memory — the shared memory of Giovanni's systems
external h: GitHub — runs the checks and keeps the history | [[github]]

g -tells-> c
g -tells-> x
c -writes events to and reads the brief from-> w
x -writes events to and reads the brief from-> w
w -is checked and rebuilt on-> h

### Containers
person g: Giovanni | [[giovanni]]
external c: Claude Code | [[claude-code]]
container hk: Start-of-chat hook — prints the brief | [[hook-session-start]]
container m: mem command — adds events, folds them, searches | [[mem]]
store ev: Event log — one file per event, append-only | [[events-log]]
store vw: Views — derived summaries, never edited by hand | [[memory-views]]
container ci: GitHub job — rebuilds the views, refuses edits to old events | [[mem-action]]

g -tells-> c
c -starts-> hk
c -runs-> m
hk -asks for the brief-> m
m -appends to-> ev
m -rebuilds-> vw
ci -checks-> ev
ci -rebuilds-> vw

## What it does
It keeps preferences, facts, decisions and open items (things still to be done), and at the start of every chat shows the [[session-brief]]: the open items and an index of rule tags, from which the chat loads the rules that fit each task ([[mem-rules]]). It is the only channel between the different Claude instances ([[claude-code]], the [[remote-assistant]] and the [[claude-app]]); this is decision ADR-0003 in [[memory-adrs]] (an ADR, "architecture decision record", is a short note that records one decision and its reasons). Since 2026-11-18 the text of private entries (open items, use notes, notes) is encrypted in the files, because the repository is public; rules stay readable (see [[events-log]]).

## How it does it
The memory is a log: every entry is one new file that is never edited afterwards, stored in [[events-log]]. One function, [[memory-fold]], reads the whole log and works out the current state (the latest ruling for each topic wins). A GitHub Action ([[mem-action]], an automatic job on GitHub) regenerates the readable files in [[memory-views]]. Claude Code writes with the command [[mem]] and with three hooks ([[hook-session-start]], [[hook-prompt]], [[hook-stop]]); the Claude app writes through [[mem-github-connector]]. The laptop's copy of the repository (its clone) is kept in step with GitHub by [[mem-sync]]: several sessions often start at the same moment on the same clone, so since 2026-11-06 only one sync at a time works on it (a lock file in the clone's `.git` folder; a sync waits for it at most 15 seconds before a download and 10 before an upload, then goes ahead anyway), and it downloads and moves forward without `git pull`, which failed when several downloads ran at once. The memory code is written in plain Python using only its standard library, with one exception: the package `cryptography` (ADR-0009), imported only where the key of the private entries exists; the GitHub job that tests the encryption installs it, the job that rebuilds the views does not. [[mem-validator]] keeps secrets and other people's contact data out.

Other files at the top of the repository: `CLAUDE.md` (the working notes for Claude Code in this repository: each principle and the check that enforces it), `AGENTS.md` (the same principles for [[codex]], which reads that file name; since 2026-12-23 it again holds every principle of `CLAUDE.md`, only the title and the sentence on who shares the repository differ), `mem.json` (two settings: `repo` = `yujideluca/workflow-memory`, which `mem/project.py` writes into the fetch instructions of the generated brief, and `seal`, the list of entry kinds whose text is encrypted: `task`, `use` and `note`), `.gitignore` (Python caches, `build/` and `.tmp-*` folders), `pipeline-check.version` (the pinned [[pipeline-check]] version, v0.9.0 since 2026-12-22), `docs/OPEN-QUESTIONS.md` (status notes and what waits for Giovanni) and `docs/TESTES-AUTOMATIZADOS.md` (the record of the automated bug-finding tests, written by [[skill-gerar-teste-automatizado]]). `mem/__init__.py` is the empty marker that makes `mem` a Python package. `quarantine/` holds event files the validator moved out of the log, each with a `.reason` note (`mem/validate.py`). Three event files from the Claude app were moved there, on 2026-11-30, 2026-12-05 and 2026-12-10 (the last by the commit of 2026-12-10 17:02 UTC); each was rejected for the same reason, written in its `.reason` note: it carried a `tags` line, which only a preference, decision or fact may carry (one was an open item, two were notes of rules used). On 2026-12-14 the folder was emptied with `mem dismiss`: the open item had already been recorded again in valid form on 2026-12-01, and the two notes were recorded again without the tag before their files were dismissed. On 2026-12-22 six more events from the Claude app were moved there. Four were dismissed the same day after being recorded again (three open items with a `tags` line and one text over 1,200 characters). Two remain, both notes of rules used that are longer than the 200 characters allowed. Three scripts are in `scripts/`: `scripts/repo_sync.py` is the check behind [[repo-sync-hook]] (a read-only report of git work that is not safely on its remote `main`, for every repository under `~/dev`; it never commits, pushes or deletes). Two scripts are run by hand: `scripts/calibrate.py` reads the Claude Code transcripts in `~/.claude/projects` read-only and recommends values for the memory constants, changing nothing; `scripts/migrate_legacy.py` was the one-time, repeatable-without-harm import from the earlier memory.

## Where it sits in the pipeline
Under every other project: they read their defaults from it and report back with `mem use`.

## Who receives its output
Every Claude instance, through the brief; [[giovanni]], through the review file in [[memory-views]].

## Engineering practices
How this project follows the golden path of [[project-template]].

### Principles
1. **Events are append-only**: a continuous integration job refuses a change to an old event file.
2. **Views are derived**: a test fails when a view was edited by hand, and the views are rebuilt on every push.
3. **Delivery order never matters**: tests check that folding the log gives the same result in any order.
4. **Giovanni's own words outrank the harvester**: a test checks that an automatic entry never rewrites one of theirs.
5. **No secrets or contact data**: a privacy test checks the boundary, and an invalid event is quarantined.
6. **Private entries are encrypted in their files**: open items, use notes and notes never reach the views; `tests/test_seal.py` checks it (ADR-0009). Since 2026-12-23 a private kind is never written in plain text: with a `--key`, or when `mem.json` no longer says which kinds are private, the command is refused. The rule covers the `mem` program only: 20 older files, most of them written by the Claude app through GitHub, hold such entries in plain text. They were read on 2026-12-23 and hold no secrets or contact data.
7. **This repository is the only interface between the Claude instances**: no new protocol.
8. **Errors are loud**: an error from outside (a file, the network, a user, another program) is reported as a named error and does not stop the program; a state the code itself guarantees is checked by an assert (a check that stops the program) that stays on in the shipped program; a default value that replaces a failed operation must carry a written reason. A text search in `pipeline-check` checks part of this.
9. **Abstraction comes late**: an interface (a common shape that several pieces of code plug into) is written only when two real users need it; the monthly architecture review checks this.
10. **Files are split by meaning**, not by line count; the file-length limit only warns.
11. **An unclear structure comes from a trial**: a short throwaway experiment before the decision; the monthly review checks this.

### Decisions
Eleven architecture decision records (ADRs, short notes that keep the reasons for a decision) in `docs/adr/` besides the template (0000) and the first note (0001, record decisions), [[memory-adrs]]: 0002 one append-only event log folded by a pure function, instead of a protocol; 0003 the roles of Giovanni and the Claude instances; 0004 a program measures and a skill judges; 0005 trim the startup brief and split memory by tool; 0006 an event is never later than the moment it is read; 0007 rules are fetched by the kind of task, so the start-up brief stays short; 0008 rules are modules and the one standing order is to route each message to its tags (no rule is printed at start); 0009 private entries (open items, use notes, notes) are encrypted in the public repository and rules stay readable; 0010 every memory output is a briefing first, so `mem rules TAG` prints one line per rule and the full text is fetched on demand; proposed 0011 keeps real-log checks separate from the rebuild and requires tags on user preferences, and proposed 0012 resolves old parallel-session targets and displays dates with rules. The design, the rules of the fold and the known limits are in `docs/DESIGN.md` (there is no root `DESIGN.md` with a decision log yet).

### Requirements
There is no requirements list. Principles 2 to 6 are pinned by named tests in `tests/` (for example the order-independence, privacy and harvester tests), run by the gate, and principle 1 by the `append-only` job on GitHub. Principles 8 to 11 are checked by `pipeline-check` (a search for silent default values and dropped asserts, and a file-length warning) and by review.

### Quality gate
The gate has two steps: the unit tests of the memory (`python3 -m unittest discover`) and the fitness checks of `pipeline-check`.

### Continuous integration
Continuous integration (CI) means automatic checks on every push. `quality-gate.yml` runs the hermetic code gate. `mem.yml` has separate `build`, `real-log` and `append-only` jobs; the latter two can report a data or history failure without stopping the view rebuild ([[mem-action]]). This repository has no branch protection on purpose: its job pushes the derived files to `main`.

### Maintenance
Technical debt is tracked as GitHub issues labelled `debt` (P1 to P3) under the [[maintenance-policy]]. The [[monthly-architecture-review]] checks the project every month; the review that was due on 2026-11-22 ran late, on 2026-12-14 (pipeline-check v0.8.0: no failure, one accepted warning about branch protection, 231 tests passing; both continuous-integration runs of commit `b6af0669` green), and the next one is due on 2027-01-14. That review fixed two defects, each with a test written first: `scripts/repo_sync.py` had reported the age of the repository folder as the age of a changed file (commit `b83d5529`), and `mem/search.py` never closed its in-memory database (commit `5f32f0c3`). It left five debts as GitHub issues: issue 5 (a note with a `--key` was written unencrypted) and issue 4 (`docs/DESIGN.md` said the repository must be private), both fixed on 2026-12-23, and, still open, issue 6 (`AGENTS.md` and the tag `codex` still name Codex, which is retired), issue 7 (`scripts/repo_sync.py` has no decision record) and issue 8 (one merged branch is still on GitHub).
