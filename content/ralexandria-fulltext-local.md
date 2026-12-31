---
id: ralexandria-fulltext-local
title: Ralexandria local-only full-text wrapper
aliases: [fulltext_local.py, local full-text lookup]
kind: program
project: ralexandria
status: active
location: ralexandria:tools/fulltext_local.py
fed_by: [ralexandria-web-rules]
feeds: []
sources: [ralexandria:tools/fulltext_local.py, ralexandria:tests/test_fulltext_local.py, ralexandria:tools/polite.py, ralexandria:docs/WEB-RULES.md]
reviewed: 2026-12-31T16:59Z
memory: []
---

## What it is

A small Python command in [[ralexandria]] that wraps the full-text resolver from [[radiology-fulltext-resolver]] while limiting it to article records already stored on the machine.

## Architecture

### Context

person i: Writer or reviewer — requests a cached full text | [[ralexandria-scene-pipeline]]
system w: fulltext_local.py — local-only wrapper
external p: polite.py — checks the local record store | [[ralexandria-web-rules]]
external r: Full-text resolver — reads and searches article text | [[radiology-fulltext-resolver]]
external h: Configured test hook script — behavior is supplied by that script

i -asks for a record from-> w
w -checks the local store through-> p
w -starts the resolver after a cache hit when no hook is set-> r
w -starts the configured hook after a cache hit when FULLTEXT_LOCAL_SCRIPT is set-> h

### Containers

container c: Command parser — accepts find/get and allowed arguments
container g: Cache gate — asks polite.py for the stored record
container u: Child process — runs the selected script in isolated Python; the crawler resolver is the default
store d: Local article records

c -calls-> g
g -checks-> d
g -starts only after a hit-> u

## What it does

The command accepts find and get. It first asks polite.py whether the requested identifier is cached locally. If the record is absent, it prints a named “not stored locally” message, exits with code 3, and does not start the resolver. If it is present, the wrapper starts the crawler resolver or the script named by FULLTEXT_LOCAL_SCRIPT in an isolated Python child process. It forwards only the selected command, identifier, search terms and optional context count.

The wrapper rejects identifiers and terms that start with a dash. The cache option is accepted only when the FULLTEXT_LOCAL_SCRIPT environment variable is present; the program checks for that variable but does not verify that the caller is a test.

## How it does it

The test file uses temporary cache records and a stand-in script. It checks that an absent record does not start the resolver subprocess; a stored record passes the allowed arguments through; options that could request refresh or another command are refused; a test cache is refused without the test hook; and a bad identifier gets a named error. The test class is configured to skip when the sibling radiology-crawler resolver file is absent. These are test definitions; this page does not claim a test run.

## Where it sits in the pipeline

The project web rules require local cache checks before the crawler resolver is called. This wrapper makes that guard part of the command path ([[ralexandria-web-rules]]).

## Who receives its output

Writing and review sessions that need a full-text record already present on the machine, and the crawler resolver they invoke.
