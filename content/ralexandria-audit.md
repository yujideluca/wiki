---
id: ralexandria-audit
title: audit.py (measures the error rate of finished entries)
aliases: [audit.py, tools/audit.py, RV-31, RV-32, RV-33, RV-34, RV-35]
kind: program
project: ralexandria
status: active
location: ralexandria:tools/audit.py
fed_by: []
feeds: []
sources: [ralexandria:tools/audit.py, ralexandria:tests/test_audit.py, ralexandria:docs/REQUIREMENTS.md, ralexandria:docs/audit-old-entries.txt]
reviewed: 2027-01-02T00:36Z
memory: []
---

## What it is
A Python command in [[ralexandria]] (a radiology encyclopedia) that helps to measure how often finished entries are wrong. The result is a number of faults per 100 sentences. A finished, or closed, entry is one whose file header says `review: passed`. The program draws the samples, writes what a checker needs, puts faults in on purpose and counts the verdicts. It uses no language model and no network; the judging is done outside it.

Giovanni asked for this on 2027-01-01: his order to finish Version 1 of the encyclopedia (a fixed list of 485 entries) asks for a measured error rate. The judges are fresh checkers: Claude instances (separate runs of the Claude language model) that did not write, review or repair the entry.

It covers the requirements RV-31 to RV-35 (a requirement tag: a comment `REQ RV-31` in a test names the row of `docs/REQUIREMENTS.md` that the test checks).

## Architecture
### Context
person s: Steering session — the Claude session that organises the work; draws samples and counts verdicts
person c: Fresh checker — a Claude instance that did not write, review or repair the entry
system a: audit.py — samples, check sheets, planted faults, rates, marker list
external r: Repository files — closed entries, claims files, list of old entries | [[ralexandria]]
external o: Sealed folder — samples, keys and verdicts, kept outside the repository

s -runs-> a
a -reads-> r
a -writes samples and keys into-> o
s -gives sheets to and collects verdicts from-> c

### Containers
person s: Steering session
container p: Sampler — draws sentences or figure markers
container h: Sheet writer — puts one sentence beside the sections of its sources
container f: Planter — writes faulty copies and the key of the faults
container e: Counter — scores found faults and computes fault rates
store r: Repository files | [[ralexandria]]
store o: Sealed folder

s -runs-> p
s -runs-> h
s -runs-> f
s -runs-> e
p -reads-> r
h -reads-> r
f -reads-> r
p -writes samples into-> o
f -writes keys into-> o
e -reads-> o

## What it does
Words used here: a cited sentence is a sentence of an entry that names a numbered source. A figure marker is one numbered point with a label on a drawing. An old entry is one named in `docs/audit-old-entries.txt` (157 entries); every other closed entry is new. The two groups are always reported apart.

```
python3 tools/audit.py sample --seed N --old K --new K --out SAMPLE
python3 tools/audit.py sheet SAMPLE --item A001 --out FILE [--place] [--whole]
python3 tools/audit.py plant --seed N --n K --out DIR --key KEY
python3 tools/audit.py score KEY FINDINGS        (or: score KEY --claims DIR)
python3 tools/audit.py rate SAMPLE VERDICTS [--unit markers]
python3 tools/audit.py markers --out FILE [--seed N --n K]
```

- `sample` draws K cited sentences from each group. The same seed (a starting number for the random draw) gives the same sample from the same entries.
- `sheet` writes, for one item of the sample, the sentence, the sentence before it (so that a word like "it" can be read), the source lines it cites and up to three best matching sections of each source's text stored on the laptop.
- `plant` copies closed entries and changes them on purpose, so that one can see what a check misses. There are four kinds of fault: a changed number, an exchanged side word (such as left and right), a wrong citation number, and two figure markers that swap places. The key is a file that names each change. The entries themselves are not changed.
- `score` counts which planted faults a check found.
- `rate` turns verdicts into faults per 100.
- `markers` lists every figure marker, or a random part of them, for a second look.

The program refuses to overwrite a sample, a key or a marker list. Samples, keys and verdicts have no default place. In use they are kept outside the repository, in a folder that only the steering session uses, so that instances that write entries never see them. A fault of a file or an argument is printed as one line starting with `audit:` and the program exits with 2. Files that hold lists are TSV (tab-separated values: one row per line, columns separated by tab characters).

## How it does it
**Sheets.** A writer of an entry keeps a claims file: for each sentence, the passages of the sources it was written from. The sheet never copies these passages, so that the checker is not led by the writer's choice. If the first sheet cannot settle a sentence, `--place` uses the writer's passages only to find where in the source to cut the sections, and `--whole` writes every section uncut. A section is otherwise cut to at most 6,000 characters. Because the sections come from bought books, a sheet or a faulty copy may only be written into the repository's untracked folders `data/` or `scratch/`, or into the system's temporary folder.

**Planted faults.** At most three faults go into one entry, at most one of them a marker exchange, and the four kinds take turns. `score` with a findings file (lines `entry | free text`) counts a sentence fault as found when a line of that entry holds the sentence's identifier or six words in a row of the changed sentence; a marker fault when a line names the figure and one of the two markers. With `--claims` it instead asks the program check `claims.check` (a check without a language model that compares sentences with the passages in the claims file). That check does not read figure markers.

**Rates.** A verdict line reads `item | ok or fault | model or person | reason`. A person's verdict wins over the models (the last one, if there are several). Otherwise the majority of model verdicts counts, and a tie counts as a fault. The program prints for each group the faults per 100 judged items, a 95 % confidence interval (Wilson score interval: the range in which the true rate plausibly lies, given the size of the sample), the share judged by a person and the items without a verdict.

## Where it sits in the pipeline
After entries are closed. It changes no entry and is separate from the one review each entry gets in [[ralexandria]]. The checkers' instructions and the helper scripts that start them are in the run folder `.parallel/2027-01-01-v1/` of the repository, which is not stored in git (the version history).

## Who receives its output
The steering session, and through its reports Giovanni.

## Notes
Run on 2027-01-01 while writing this page: the 17 tests of `tests/test_audit.py` pass.

Results of 2027-01-01, reported by the steering session:

- **First sentence sample.** 60 sentences from the 157 old entries (19,530 cited sentences). 59 were judged, with 0 faults: 0.0 per 100 (95 % interval 0 to 6.1). None was judged by a person. One sentence has no local source text. 11 of the 60 could not be judged from the first sheet because the chosen sections missed the passage (7 of these 11 were in entries without a claims file). For this reason the second stage (`--place`, `--whole`) and the line with the sentence before were added.
- **Planted faults, fresh checkers** (53 sentences, 23 of them with a fault): changed number 3 of 3 found; exchanged side word 7 of 10 (3 could not be judged, none was called right); wrong citation number 0 of 10. No false alarm in 30 untouched sentences.
- **Planted faults, `claims.check` alone** (seed 3, 100 faults): number 5 of 6; citation 31 of 31 testable; side word 0 of 11; exchanged markers 0.
- **Figure markers** (not yet verified): checkers that see the drawn figure with its numbers found 20 of 20 exchanged marker pairs and named a fault in 1 of 20 untouched figures. The closed entries hold 838 figures with 4,040 markers.
- **The quick marker check is a lower bound** (2027-01-01): on the first four new entries the quick checker named a fault in 1 of the 42 figures it was shown before the review, and the one review of each entry then named markers on the wrong structure in several of them, mostly in patient images. The marker rate measured with it on old entries (0.42 per 100) therefore counts only the faults such a checker sees.
