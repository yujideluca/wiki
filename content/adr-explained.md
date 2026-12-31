---
id: adr-explained
title: ADRs and the decision log explained
aliases: [architecture decision record, decision log, ADR explained]
kind: decision
project: none
status: active
location: project-template:docs/adr
fed_by: []
feeds: []
sources: [project-template:docs/adr, project-template:DESIGN.md, QuizApp:docs/adr, wiki:docs/adr, workflow-memory:docs/adr, machine-bootstrap:docs/adr, status-quo:docs/adr, codex-pbar:docs/adr, codex-skills:docs/adr, radiology-crawler:docs/adr, pipeline-check:docs/adr, token-thrift:docs/adr]
reviewed: 2026-12-31T16:59Z
---

## What it is
An ADR (architecture decision record) is a short note that records one important decision: the context, the decision, the alternatives that were considered and the consequences ([adr.github.io](https://adr.github.io/)). It answers the question a future reader always has: "why is it built this way?". A decision that touches the structure of a project gets an ADR; a smaller one gets a row in the decision log, a table in `DESIGN.md`.

## What it does
Each ADR is a numbered Markdown file in `docs/adr/`. The blank form asks for a status, a date, the maintenance type of the standard ISO/IEC/IEEE 14764 (initial, corrective, adaptive, perfective or preventive; see [[maintenance-policy]]) and who decided, although some records leave out some of these. ADR-0001 is "record decisions as ADRs" in every project except [[ralexandria]], which has no number 0001; `0000-template.md` is the blank form. The same shared decision appears in each repository under its own number: "the program measures, a skill judges" is 0013 in [[quizapp-adrs]], 0005 in the wiki, 0004 in workflow-memory, 0002 in pipeline-check and 0003 in the other projects, except [[ralexandria]], which has no such record. The number of ADRs per project: QuizApp 15 (0014, of 2026-11-06, is the simulated FSP exam cases mode, FSP being the Fachsprachprüfung, the German medical-language exam), wiki 11 (0011 is "the wiki is English only"), workflow-memory 12 (0011 and 0012 are marked proposed; see [[memory-adrs]]), token-thrift 4 (0002 one program with three commands, 0004 how its history file is merged and locked; see [[token-thrift]]), codex-pbar 6 (0006, of 2026-12-14, records the footer's own wrapper folder, a move made on 2026-11-06; see [[codex-pbar]]), machine-bootstrap 6 (0006, of 2026-12-23, a secrets backup leaves links out and names them; see [[machine-bootstrap]]), pipeline-check 3, codex-skills 3, radiology-crawler 9 (0007, of 2026-11-09, turns the product into a finding description assistant; 0008 stores its findings as sourced JSON (JavaScript Object Notation, a plain-text data format) files, one folder per imaging method; 0009, of 2026-11-14, chooses the finding engine method, retrieve and rerank over that inventory, see [[radiology-finding-engine]]), status-quo 7 (0001 to 0007, among them 0002 portable Rust widgets, 0004 a host compatibility layer (amended on 2026-11-18: the tray sits on the desktop background by default on every system; and on 2026-11-19: on Windows without OpenGL the panel is see-through too, see [[status-quo]]), 0005 the free-canvas layout of its tray and 0006, of 2026-11-18, installers proven by real runs on bare machines, and 0007, of 2026-11-19, updates through GitHub: the repository raises its dependencies and installed trays install a newer release by themselves), 2 in [[project-template]] (0001 and 0003), 32 in [[mobile-slicer]] (0001 to 0033, with no 0011), 7 in [[ralexandria]] and 5 in [[kachinsky]]. Two were added on 2026-11-18: in [[workflow-memory]] ADR-0009 (private entries are encrypted, because the repository is public) and in the quiz app ADR-0015 (GitHub refuses a commit on main whose automatic checks have not passed, also from the owner). On 2026-11-22 [[workflow-memory]] gained ADR-0010: every memory output is a briefing first, and the full text is fetched on demand ([[mem-rules]]). Proposed ADR-0011 (2026-12-29) keeps checks on real event data separate from the view rebuild; proposed ADR-0012 (2026-12-30) resolves parallel-session targets and displays dates with rules ([[memory-adrs]]).

## How it does it
Nothing checks the ADR text itself. The rule "decisions are written where the code is" is a principle in the template's `CLAUDE.md` and in many projects' own copy of that file (not, for example, in those of [[codex-pbar]], codex-skills, [[ralexandria]] and [[workflow-memory]]); the monthly review ([[monthly-architecture-review]]) looks for decisions that were made without a record. A decision stated only in chat is not considered recorded.

## Where it sits in the pipeline
It is the last step of [[code-security-pipeline]]: after a structural change is accepted, its reason is written down. The per-project lists are in the `checks-` pages, and the shared decision is described in [[maintenance-pipeline]].

## Who receives its output
Future readers: [[giovanni]], Claude sessions and the [[monthly-architecture-review]].
