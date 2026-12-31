---
id: mem
title: mem (memory command)
aliases: [bin/mem, mem CLI]
kind: program
project: workflow-memory
status: active
location: workflow-memory:bin/mem
fed_by: [claude-code, codex, giovanni, remote-assistant]
feeds: [events-log]
sources: [workflow-memory:bin/mem, workflow-memory:mem/__main__.py, workflow-memory:mem/install.py, workflow-memory:mem/cli.py, workflow-memory:mem/tags.py, workflow-memory:docs/adr/0008-router-rules-as-modules.md]
reviewed: 2026-12-31T16:59Z
---

## What it is
`mem` is the command-line tool of [[workflow-memory]] (a command-line tool is a program you run by typing its name and options in a terminal). It is how [[claude-code]] and the [[remote-assistant]] read and write the shared memory. It is written in Python 3 and needs nothing beyond Python's standard library.

## Architecture
### Context
person g: Giovanni — runs it by hand now and then | [[giovanni]]
person c: Claude Code — writes events and reads the brief | [[claude-code]]
person x: Codex — the same, with its own scope | [[codex]]
person r: Remote assistant — the same, from the phone | [[remote-assistant]]
system m: mem — the memory command
external e: Event log — the files it reads and writes | [[events-log]]
external h: GitHub — where the memory is kept in step | [[github]]

g -runs-> m
c -runs-> m
x -runs-> m
r -runs-> m
m -reads and appends to-> e
m -synchronises with-> h

### Containers
person u: Giovanni or an assistant
container cl: cli.py — reads the command line and calls the modules
container ev: Events — write and read event files
container fo: Fold — turns the log into the current entries | [[memory-fold]]
container ck: Checks — validator, harvester and pendencies | [[mem-validator]], [[mem-harvester]]
container se: Search — finds entries by words | [[mem-search]]
container sy: Sync and installer — GitHub pull and push, Claude Code hooks | [[mem-sync]]
store lg: Event log — one file per event | [[events-log]]
store vw: Views — the readable files it builds | [[memory-views]]

u -runs-> cl
cl -calls-> ev
cl -calls-> fo
cl -calls-> ck
cl -calls-> se
cl -calls-> sy
ev -writes and reads-> lg
fo -writes-> vw

## What it does
It writes one new event file per change ([[mem-add]], [[mem-use]], [[mem-task]], and also feedback, forget, done, claim and similar), prints the brief, searches the memory ([[mem-search]]), checks files for problems, builds the readable files in [[memory-views]], synchronises with GitHub, and installs its own Claude Code hooks. Since 2026-11-18 it also encrypts private entries (open items, use notes, notes; see [[events-log]]): `mem key init` makes the key once, `mem key status` says whether the key works and how many private entries cannot be read here. Where the key is missing, `mem` refuses to write a private entry instead of writing it in plain text. The proposed architecture decision record 0012 adds a date to displayed rules, marks the newer wording as current when two rules disagree, resolves old targets when unambiguous, and suggests similar rules from the same topic after `mem add` ([[memory-adrs]], [[mem-add]], [[memory-fold]]).

## How it does it
The file `mem/cli.py` reads the command line and calls the modules: `events.py` (writing and reading event files), [[memory-fold]] (`core.py`), [[mem-validator]], [[mem-harvester]], [[mem-pendency]], `search.py`, `project.py`, [[mem-sync]] and `install.py`.

## Where it sits in the pipeline
It is the door through which the memory is written on the laptop. The hooks call it too, as `mem hook-session-start`, `mem hook-prompt` and `mem hook-stop`.

## Who receives its output
[[events-log]] (the new files) and the terminal (the brief, search results).

## Functions
- `mem add --type pref --owner user --key topic --tags TAG[,TAG] "rule"`: record a correction or lasting preference; a user-owned preference without a tag is refused
- `mem feedback REF wrong|stale|helpful|not_helpful`: rate an entry
- `mem forget REF`, `mem done REF`, `mem archive REF`, `mem reopen REF`: delete, solve, park, bring back Since 2026-11-18 these commands (and `mem claim`, `mem feedback`) are refused when REF names no entry or when several entries end with it, which happens with entries the harvester wrote for the same key; the refusal lists the full names, and the full name of one entry is then given instead of REF. Before that date such a command wrote an event that changed nothing and said nothing.
- `mem claim REF`: claim a task (the earliest claim wins)
- `mem pending`, `mem scope`: list and scope open items
- `mem brief`, `mem search "words"`: print the brief (the router, the tag index and the open items; `--full` prints the old ranked list of rules), full-text search
- `mem add ... --tags deploy,git`: record a rule with the kinds of task it belongs to
- `mem rules TAG [TAG ...]`, `mem tag KEY TAG ...`: print the one-line rule briefing for task tags; `mem rules --full` prints full wording; change the tags of a rule ([[mem-rules]])
- `mem check`, `mem quarantine`, `mem dismiss`: validity of event files
- `mem promote`, `mem compact [--apply]`: make habits global; summarise old entries
- `mem build [--check]`: regenerate the views
- `mem sync [--pull] [--push]`, `mem install-hooks` (`mem/install.py`: wires the hooks into a Claude Code `settings.json`, idempotent, with a backup); `python3 -m mem` runs the same command line (`mem/__main__.py`)
