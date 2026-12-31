---
id: memory-fold
title: The fold (core.py)
aliases: [fold, core.py, resolve]
kind: function
project: workflow-memory
status: active
location: workflow-memory:mem/core.py
fed_by: [events-log]
feeds: [memory-views, session-brief]
sources: [workflow-memory:mem/core.py]
reviewed: 2026-12-31T16:59Z
---

## What it is
"The fold" is the single function at the heart of [[workflow-memory]]: it takes the whole log of events and "folds" it into the current state (like folding a long list into one result). In programming terms it is a [pure function](https://en.wikipedia.org/wiki/Pure_function): the same input always gives the same output and it changes nothing else. It lives in `mem/core.py`.

## What it does
For each topic (scope plus key) the latest ruling wins; the same ruling repeated adds evidence; a negation counts as a change; `forget` and `done` close their target; feedback changes how prominent an entry is (`wrong` removes it from the brief and lists it for Giovanni to review). An event from the automatic [[mem-harvester]] never overwrites Giovanni's own words. The proposed architecture decision record 0012 also normalizes `target` and `supersedes` values written as a `#ref`, a rule key or a short ref shared by entries of one key; a shared ref that names different rulings stays unresolved and appears in [[memory-views]]. `forget` and `done` act on all targets they can resolve. If two writers give the same key different texts within 24 hours, the result is a conflict that Giovanni sees, not a silent merge. It then ranks the entries for the brief: preferences never fade; other types fade with a half-life (the time after which weight halves): 180 days for decisions and facts, 7 days for notes, stretched by each reported use ([[mem-use]]). The start-up brief no longer prints this ranking (it uses tags, see [[mem-rules]]); the [[mem]] command still prints it in full.

## How it does it
The result does not depend on the order in which events arrive and is [idempotent](https://en.wikipedia.org/wiki/Idempotence) (applying a duplicate changes nothing); both properties are tested. Events are sorted by time and then id, and duplicates count once. An event time later than the moment of reading is capped at that moment (the original stamp stays in `ts_claimed`), so a writer with a wrong clock cannot reorder the log (ADR-0006, an architecture decision record: [[memory-adrs]]). The function `brief()` fits the entries into a budget of 2,900 characters (`BRIEF_BUDGET`); with about 1,100 characters of fixed how-to text the whole brief is about 4,000 characters, which is 2.5 % of the median first turn measured on 2026-10-19 (44,860 tokens); the numbers were calibrated with `scripts/calibrate.py`. Preferences are pinned, so the budget never drops them; it limits only decisions, facts and notes. `brief()` can also shorten each rule to a given length (used after `/clear`), and an entry scoped `instance:X` is shown only to the tool named X. Tags (the kinds of task a rule belongs to, see [[mem-rules]]) are part of the ruling: the same words with different tags are a new ruling, and an event with no tags line only restates. Since 2026-11-18 a private entry (see [[events-log]]) is left out of two steps: it is never copied into a digest (a summary entry, which is a plain file) and never compared with others for near-duplicates (without the key all private texts read the same).

## Where it sits in the pipeline
Between [[events-log]] and everything that shows memory.

## Who receives its output
The [[session-brief]] (through [[hook-session-start]]) and [[memory-views]] (through [[mem-action]]).
