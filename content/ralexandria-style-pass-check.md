---
id: ralexandria-style-pass-check
title: style_pass.py (proves a style pass only added paragraphs)
aliases: [style_pass.py, tools/style_pass.py, RV-30]
kind: program
project: ralexandria
status: active
location: ralexandria:tools/style_pass.py
fed_by: []
feeds: []
sources: [ralexandria:tools/style_pass.py, ralexandria:tests/test_style_pass.py, ralexandria:docs/REQUIREMENTS.md, ralexandria:docs/STYLE-PASS-BRIEF.md]
reviewed: 2027-01-01T21:33Z
memory: []
---

## What it is
A Python command in [[ralexandria]] (a radiology encyclopedia) that compares an entry before and after a [[ralexandria-style-pass]], the step that adds short easy paragraphs to a written entry. It proves, without a language model, that nothing already there was changed. It is requirement RV-30 (a requirement tag: a comment `REQ RV-30` in a test names the row of `docs/REQUIREMENTS.md` that the test checks).

## Architecture
### Context
person g: A Claude instance — runs the check after adding paragraphs, or lists them to judge them
system s: style_pass.py — compares two versions of one entry
external o: Copy of the entry — made before the change, in a temporary folder
external n: Changed entry — the file in content/ | [[ralexandria]]

g -runs-> s
s -reads-> o
s -reads-> n

### Containers
person g: A Claude instance
container p: Splitter — cuts each file into paragraphs and fenced blocks
container a: Matcher — finds the old units in the new file in order, the rest are additions
container f: Rule check — tests each added paragraph for being plain prose, then prints faults or the count
store o: Before and after files

g -runs-> p
p -reads-> o
p -gives units to-> a
a -gives additions to-> f

## What it does
```
python3 -I tools/style_pass.py check OLD.md NEW.md
python3 -I tools/style_pass.py added OLD.md NEW.md
```
The first form passes only when every paragraph, heading and block of the old file stands unchanged and in the same order in the new one, and every added paragraph is plain prose. On the model entry (commit 896a472, before and after) it prints `style pass ok: 13 paragraphs added, every old paragraph unchanged`. Otherwise it prints lines that start with `FAULT:` and exits with 1.

An added paragraph is refused when it is a heading, list, table or other block, holds a citation mark (a number in square brackets, or "(one source)"), holds any digit or a link or a question mark, is longer than 60 words, or stands after the "Related entries" or "Sources" heading.

The second form prints the added paragraphs with numbers, for the instance that judges them. With other arguments the command prints its help and exits with 2; a file that cannot be read also gives 2.

## How it does it
A unit is a run of lines between blank lines. A fenced block (text between two lines of three backticks, used in entries for figures and scenes) counts as one unit even with blank lines inside, so text slipped into it counts as a change. The file header is covered in the same way. The program walks the new file and ticks off the old units in order; any old unit left over means one was changed, removed or moved, and any unit not matched is an addition.

Limits (read from the code): it does not judge whether a paragraph is true or helpful (the second instance of the style pass does that); the test for headings and lists looks at the first character of every line of the paragraph (since commit 099aec0; before it, only at the first character of the paragraph); it does not count how many paragraphs were added.

## Where it sits in the pipeline
The proof step of the [[ralexandria-style-pass]], run by the writing instance and again after repairs.

## Who receives its output
The instance or session that ran it.

## Notes
Run on 2027-01-01: the seven tests of `tests/test_style_pass.py` pass, and the first form on the model entry gave the line quoted above.
