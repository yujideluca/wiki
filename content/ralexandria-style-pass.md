---
id: ralexandria-style-pass
title: Ralexandria style pass (plain paragraphs added to reviewed entries)
aliases: [style pass, Feynman style pass, RV-30 style pass]
kind: process
project: ralexandria
status: active
location: ralexandria:docs/STYLE-PASS-BRIEF.md
fed_by: []
feeds: []
sources: [ralexandria:docs/STYLE-PASS-BRIEF.md, ralexandria:tools/style_pass.py, ralexandria:docs/REQUIREMENTS.md, ralexandria:CLAUDE.md, ralexandria:docs/WRITER-BRIEF.md, ralexandria:docs/REVIEW-CHECKLIST.md]
reviewed: 2027-01-02T00:44Z
memory: []
---

## What it is
The way an entry of [[ralexandria]] (a radiology encyclopedia) that is already written is made easier to understand without changing what was checked. A new Claude instance (a separate session of the Claude assistant with no earlier conversation) adds short paragraphs with everyday comparisons and sentences that say why the next point follows. The model for the style is the books of the physicist Richard Feynman. Giovanni decided on 2027-01-01 that the entries get this style but keep the traditional structure (the same section order and headings) and get no self-test questions. An everyday comparison may stand without a source.

## Flow
trigger t1: A written entry gets the style pass
step s1: A new instance copies the entry, then adds short paragraphs without a citation
step s2: A program proves that the old text is unchanged and the additions are plain prose | [[ralexandria-style-pass-check]]
step s3: A second new instance, read only, judges each added paragraph
decide d1: Is any paragraph faulted?
step s4: The steering session removes or repairs it and runs the check again
product p1: The entry is easier to read and keeps its mark of a passed review | [[ralexandria]]

t1 -> s1
s1 -> s2
s2 -> s3
s3 -> d1
d1 -yes-> s4
d1 -no-> p1
s4 -> p1

## What it does
It adds, at the lead and at places where a first-time learner would get lost, paragraphs that start from something familiar (a shadow on a wall, an echo in a valley) and then say what is the same in the topic. A citation is the numbered mark that ties a sentence to a source. The added paragraphs carry none, so they may only say in everyday words what the cited sentences right after them say. They add no fact about anatomy, disease, machines or numbers.

An entry that passed its one independent review is marked `review: passed` in its header. It keeps that mark without a second review, because the program proves that the reviewed text is untouched; only the added paragraphs are read by the second instance.

## How it does it
The instruction for both instances is `docs/STYLE-PASS-BRIEF.md`. The steering session (the Claude session that organises the work) starts one writing instance per entry. The proof needs no language model: [[ralexandria-style-pass-check]] compares the copy made before the change with the new file.

Rules for the added text: 3 to 15 paragraphs for an entry, each at most 60 words; none where the text is already clear; one comparison that carries the entry and is taken up again; where a comparison would mislead, a sentence says where it stops. The brief records that on the first entries the checking instance faulted 14 of 54 paragraphs, mostly because the everyday thing did not behave like the topic at the step it was meant to explain, and turns these cases into further rules.

New entries follow the same style from the start: the writer instruction (`docs/WRITER-BRIEF.md`) tells the writer to open a hard section with such a paragraph.

## Where it sits in the pipeline
After an entry is written and, for older entries, after its review in [[ralexandria]]. The proof step is [[ralexandria-style-pass-check]].

## Who receives its output
Learners who read the entries.

## Steps
1. Writing instance: copies the entry to a scratch folder (a temporary working folder) as the "before" version. Output: the copy.
2. Writing instance: reads the entry as a learner new to the topic and adds paragraphs by small single edits. It changes no other file and does not commit. Output: the changed entry.
3. Writing instance: runs `tools/style_pass.py check` on the two versions, which must print `style pass ok`. Output: a report of at most 25 lines.
4. Second new instance: lists the added paragraphs with `tools/style_pass.py added`, reads the whole entry and answers `ok` or `fault` with a reason for each. A fault is a false claim, more said about the topic than the cited sentences, a wrong picture for a learner, a term explained only later, or empty talk. It changes no file. Output: one line per paragraph.
5. Steering session: removes or repairs each faulted paragraph by a small edit and runs the check again. Output: the finished entry.

## Notes
State on 2027-01-01: 157 entries passed the style pass (the entry on the radiograph, which is the model, 14 physics and technique entries and 142 anatomy entries), in commits 896a472, a2fc9ff, eb7f52a, 0483fc1, 268fe77, 2803c01, b4c754c and 36ab8bf on branch `main` of the private repository. The echocardiography entry and the glossary entry were not styled. The styled text was not looked at on the phone. The count of 157 agrees with the number of entry files changed in those commits.
