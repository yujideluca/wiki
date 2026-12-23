---
id: quizapp-design-doc
title: QuizApp DESIGN.md
aliases: [design document, decision log]
kind: data
project: quizapp
status: active
location: QuizApp:DESIGN.md
fed_by: []
feeds: []
sources: [QuizApp:DESIGN.md]
reviewed: 2026-12-23T04:26Z
---

## What it is
`DESIGN.md` is the living design document of [[quizapp]]: what the app is, its design goals, its architecture (C4 diagrams, a way of drawing software at several zoom levels, written in Mermaid), spaced repetition, content, persistence, card management (suspending and removing cards), the user interface (UI), languages, debuggability, testing, the decision log and the known limitations. "Living" means it is kept up to date with the code.

## What it does
It explains how the app is built and why. On 2026-11-07 the row of the FSP (Fachsprachprüfung, the German medical-language exam) cases and the pack section were updated for the script-style cases, per-step counting and schema 3, with a decision-log row, and the pool sizes are given "as built into version 2.9.0 (pool 9)". Before that, on 2026-11-06: the mode table gained FSP-Fälle (58 simulated FSP exam cases; FSP is the Fachsprachprüfung, the German medical-language exam; [[fsp-case]]), the pack section says the pack has eight files and schema 2, and the decision log has a row for it.Each row of the decision log has a Type taken from the maintenance categories of the standard ISO/IEC/IEEE 14764: corrective (fixing a fault), adaptive (adjusting to a changing environment), perfective (improving), preventive (preparing against future problems) or initial. Before those, the row of 2026-11-18 records that main is protected for the owner too and that `tools/push_main.sh` is the way to main (ADR-0015; an ADR is an architecture decision record, a short note that keeps the reasons for a decision). Two rows were added on 2026-12-14, the monthly review: a Corrective one (the score of an FSP case without steps was NaN, now 0; [[fsp-case]]) and a Preventive one, "Monthly architecture review" (pipeline-check v0.8.0: 8 checks, no failure, 1 warning, the release APK (Android Package, the installable app file) at 82 % of its 3 MB limit, which became debt issue 12). In the same review section 3 (the C4 container diagram, the source tree and the key pieces) was brought up to date: it now names the FSP case classes (`FspCase`, `FspCaseRun`, `FspGrading`), the case screen (`FspCaseScreen`) and the in-app updater (`AppUpdater`), which the FSP mode (ADR-0014) had left out. On 2026-12-22 an Adaptive row recorded the new version v0.9.0 of pipeline-check (the program that measures the project) and four code-structure rules, among them that the file-length limit only warns. "Last updated" is 2026-12-22.

## How it does it
It is updated in the same commit as any change to the architecture, the modes, the scheduler or grader, the persistence or the UI flow; structural decisions also get an ADR (architecture decision record, [[quizapp-adrs]]). It is reviewed every month ([[monthly-architecture-review]]).

## Where it sits in the pipeline
Next to the code it describes. This wiki's QuizApp pages are drawn largely from it.

## Who receives its output
Claude (before changing the app) and Giovanni.
