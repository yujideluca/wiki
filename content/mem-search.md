---
id: mem-search
title: mem search
aliases: [memory search]
kind: function
project: workflow-memory
status: active
location: workflow-memory:mem/search.py
fed_by: [events-log]
feeds: []
sources: [workflow-memory:mem/search.py, workflow-memory:tests/test_bughunt.py]
reviewed: 2026-12-14T12:54Z
---

## What it is
`mem search` is a full-text search over every memory entry, including the ones too old to appear in the brief and open items that were parked. Use it when the brief says "N more entries did not fit".

## What it does
`mem search "words"` prints the matching entries together with their `#code`.

## How it does it
It builds a temporary index with SQLite FTS5 ([SQLite](https://www.sqlite.org/) is a small database engine; FTS5 is its full-text search feature) from the log every time it is called and never stores it in the repository. The index lives in memory only (an SQLite in-memory database). Until 2026-12-14 the program never closed that database, so every run of the tests printed a `ResourceWarning: unclosed database` (a Python notice that a resource was left open); the index now closes its database when the index object is dropped (`weakref.finalize` in `mem/search.py`). A test in `tests/test_bughunt.py` (`SearchIndexTests`) creates and drops an index and fails if the warning appears. If wanted, "vector" (meaning-based) search could be added later without touching the log.

## Where it sits in the pipeline
Used when the short brief does not contain what is needed.

## Who receives its output
The Claude instance that searched.
