---
id: mem-add
title: mem add (record a preference or fact)
aliases: [add entry, record preference]
kind: function
project: workflow-memory
status: active
location: workflow-memory:mem/cli.py
fed_by: []
feeds: [events-log]
sources: [workflow-memory:mem/cli.py, workflow-memory:mem/tags.py]
reviewed: 2026-12-31T16:59Z
---

## What it is
`mem add` is the command that records a new entry in the memory: a preference, a fact, a decision, a task or a note. It is what Claude runs when Giovanni corrects it or states a lasting preference.

## What it does
`mem add --type pref --owner user --key topic --tags TAG[,TAG] "the rule"` writes one event file. Each entry has a `key`, a short name for its topic. A newer entry with the same key replaces the older one: the new entry is automatically marked as superseding the old, so a rule that Giovanni changes is updated rather than duplicated. A user-owned preference without `--tags` is refused and the command names the available tags. Add `--tags deploy,git` to say for which kinds of task the rule matters (see [[mem-rules]]): a replacement keeps the old tags unless `--tags` says otherwise, and `--tags -` clears them.

## How it does it
The entry is checked by [[mem-validator]] before it is written, and the text may be at most 1200 characters. Empty or placeholder text ("...", "TODO", a single letter) is refused, because three rules with the text "..." were once recorded by mistake and shown in every task of their kind. The `owner` field matters: `user` means the words are Giovanni's own, which the automatic [[mem-harvester]] may never overwrite. The proposed architecture decision record 0012 adds a suggestion after a rule is written: up to five active rules with the same key prefix that share at least three words, plus a suggested command to record a replacement. The writer decides whether the older rule is actually superseded. Since 2026-11-18 an entry of a private kind (a note; open items and use notes have their own commands) is written encrypted, and refused when the key is missing (see [[events-log]]). Since 2026-12-23 a private kind is also refused together with `--key`, and `--supersedes` accepts only codes of entries that exist. Rules written with `mem add` stay plain text.

## Where it sits in the pipeline
Used whenever Giovanni corrects Claude or states a lasting preference (a rule in the global instructions, [[global-claude-md]]).

## Who receives its output
[[events-log]].
