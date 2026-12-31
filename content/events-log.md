---
id: events-log
title: events/ (the memory log)
aliases: [events, event files, append-only log]
kind: data
project: workflow-memory
status: active
location: workflow-memory:events
fed_by: [mem, mem-add, mem-github-connector, mem-harvester, mem-task, mem-use]
feeds: [mem-action, mem-search, mem-validator, memory-fold]
sources: [workflow-memory:mem/events.py, workflow-memory:docs/DESIGN.md, workflow-memory:mem/sync.py, workflow-memory:mem/validate.py, workflow-memory:mem/cli.py, workflow-memory:mem/tags.py, workflow-memory:mem/core.py]
reviewed: 2026-12-31T16:59Z
---

## What it is
The `events/` folder is the memory itself: one Markdown file per event, stored in `events/YYYY/MM/` and named `<time>-<instance>-<6 characters>.md`. The file name is the event's id, and its last segment is the `#code` you see in the brief. An "event" is a record of one thing that happened, such as "Giovanni stated this preference".

## What it does
It holds every preference, fact, decision, task and note, plus "control" events that change the state of others (feedback, claim, done, forget, use, archive, reopen, rescope). Private kinds are encrypted by `mem`; since 2026-12-23 it refuses to write one in plain text. Files are never edited or deleted, which means two writers can never conflict (decision ADR-0002 in [[memory-adrs]]; an ADR, "architecture decision record", is a short note that records one decision and its reasons).

## How it does it
Each file has a header (`type`, `scope`, `key`, `owner`, `instance`, `ts`, and optionally `supersedes`, `target`, `signal`, `category`, `tags`) followed by one or two sentences. A job in continuous integration (CI, automatic checks on every push) named `append-only` rejects any edit to an existing file. Invalid files are moved to a `quarantine/` folder by [[mem-validator]], each with a `.reason` note. After a person has read the reason, `mem dismiss NAME` (the file name without `.md`) deletes the file and its note from the folder. On 2026-12-14 the folder was emptied this way: it held three files, each refused because it had a `tags` line on a kind of entry that may not carry one (tags apply only to a preference, a decision or a fact), and their content had been recorded again in a valid form first. A line break inside a header value is turned into a space when the file is written, so a value can never start another header line (for example a forged `owner: user`). The optional `tags` line lists the kinds of task a rule matters for ([[mem-rules]]); a line with only `-` clears them. Since proposed architecture decision record 0012, target and supersedes references are normalized when the log is folded; an ambiguous short ref stays unresolved and is listed as a warning ([[memory-fold]], [[memory-views]]). Since 2026-11-18 some entries are private: the text of an open item, of a `mem use` note and of a note is encrypted (turned into unreadable characters that only the holder of a key can turn back) before the file is written. Such a file has the header line `sealed: v1` and a long token in place of its text. The key is the file `~/.config/mem/key` on the laptop and is in no repository. A copy is kept in Giovanni's Google Drive (file "workflow-memory key (mem private entries) 2026-11-18.key"); on a new machine it is restored before `mem` is used. Entries written before 2026-11-18 were plain text; on that day the history of the repository was rewritten once, with Giovanni's approval, so that they are encrypted in every commit (four older ones were left readable: one note with a key, written by the Claude app, and three notes of rules used). A copy of the repository made before that day still holds the plain text and is never pulled or pushed again; the laptop keeps one such copy as a backup in `~/Documents/backups/workflow-memory-before-rewrite.bundle`. A reader without the key, such as the CI job on GitHub or the Claude app, gets a fixed placeholder text and the entry still counts. Rules (preferences, facts, decisions) stay readable by everyone. The reason: the repository is public and open items had come to hold names and amounts from Giovanni's private matters (ADR-0009). Encryption is done by `mem`, so it does not cover everything: an open item or note that the Claude app writes itself is stored as plain text, and so is a note given a key with `mem add --key` (GitHub issue 5).

## Where it sits in the pipeline
Written by [[mem]] on the laptop and by [[mem-github-connector]] for the Claude app; read by [[memory-fold]]. New event files travel between the laptop and GitHub through [[mem-sync]], which downloads before the memory is read and uploads after new events are written.

## Who receives its output
[[memory-fold]] and [[mem-action]].
