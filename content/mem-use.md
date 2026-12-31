---
id: mem-use
title: mem use (report which entries shaped a task)
aliases: [use report]
kind: function
project: workflow-memory
status: active
location: workflow-memory:mem/cli.py
fed_by: []
feeds: [events-log]
sources: [workflow-memory:mem/cli.py, workflow-memory:mem/core.py]
reviewed: 2026-12-31T16:59Z
---

## What it is
`mem use REF1,REF2 --note "how"` is the end-of-task report. It names the memory entries (by their short `#code`) that shaped the work, and says in a few words how they did.

## What it does
Each reported use makes the entry fade more slowly: its "half-life" (the time after which its weight in the brief halves) is stretched by the factor `1 + log2(1 + uses)`. Rules that are really used therefore stay high in the full ranked list that `mem brief --full` prints ([[mem]]), and unused ones gradually drop out (the start-up brief itself prints no rule, only the tag index, see [[mem-rules]]). For an open item, it also records when and how it was last checked. When older `use` events name a rule by its `#ref`, key or a shared short ref, the fold resolves the target only if it identifies one rule unambiguously; unresolved shared refs are listed as warnings ([[memory-fold]], [[memory-views]]). It is also the point at which the wiki update is triggered ([[end-of-task]]).

## How it does it
It writes a `use` event listing the entries as `target: ref1, ref2` and one short line of note (the note has a length limit). Since 2026-11-18 the note is written encrypted (see [[events-log]]); the list of entries it refers to stays readable, because the CI (continuous integration) job on GitHub counts uses from it. Since 2026-12-23 it accepts only codes of entries that exist, so free text cannot end up in that readable list.

## Where it sits in the pipeline
The very last step of every task, right after `wiki publish`.

## Who receives its output
The memory log [[events-log]]; [[memory-fold]] counts the uses when it ranks entries for the brief.
