---
id: skill-yuji-grill
title: Skill: yuji-grill
aliases: [yuji-grill, grill]
kind: skill
project: skills
status: active
location: home:.claude/skills/yuji-grill
fed_by: []
feeds: [skill-brainstorming]
sources: [home:.claude/skills/yuji-grill/SKILL.md]
reviewed: 2026-11-30T23:05Z
---

## What it is
A skill is a packaged set of instructions that Claude loads when a task of that kind comes up. It is a folder with a file `SKILL.md`: a name, a description that decides when the skill is loaded, then the instructions ([[skills]]).

The skill "yuji-grill" is an interview. Giovanni brings a raw idea (software or not) and Claude questions them in rounds until the idea is concrete enough to act on. Its description says: a relentless interview in rounds that turns Giovanni's raw idea into a concrete, specific one, written to an idea file as it goes; it hands software ideas to [[skill-brainstorming]]; it runs only when Giovanni types `/yuji-grill` or asks for it by name. The skill's header sets `disable-model-invocation: true`, so Claude never loads it on its own. It is adapted from the `grilling` skill in the open-source repository mattpocock/skills (commit fe3b143, MIT licence; the licence text is in the skill folder), and Giovanni decided its rules in a question session on 2026-11-30 (questions F1 to F18). It exists for Claude Code only; it is not copied to the Codex skill folder ([[codex-skills]]), because Codex is retired.

## Flow
trigger t1: Giovanni types /yuji-grill with a raw idea | [[giovanni]]
step s1: Maps the idea as a tree of decisions and finds the ones that can be asked now
step s2: Asks numbered questions with a recommended answer; repeats in rounds until all six branches are covered
step s3: Shows a short analysis of the round: settled, vague, contradictions, scope
step s4: Writes or updates the idea file after every round
step s5: Shows a summary and waits for Giovanni's OK
decide d2: Is it a software idea?
step s6: Hands the idea file to brainstorming | [[skill-brainstorming]]
product p1: A finished idea file in IDEA.md or ~/dev/ideas
product p2: A software idea ready for sizing and design | [[skill-brainstorming]]

t1 -> s1
s1 -> s2
s2 -> s3
s3 -> s4
s4 -> s5
s5 -> d2
d2 -yes-> s6
d2 -no-> p1
s6 -> p2

## What it does
Claude interviews Giovanni about the idea and writes down what becomes clear. It does not build anything during the session. Questions make the idea real; they never ask for taste or feelings for their own sake. Each question carries Claude's recommended answer and one sentence of reason, so Giovanni can accept it with "yes". An answer counts as settled only when it holds a number, a real example or a clear boundary (what is in and what is not). Vague words such as "fast" or "simple" are marked and asked again in measurable terms. Claude looks up facts itself, through a cheap helper assistant (a subagent on the model `haiku`), instead of asking Giovanni.

## How it does it
A `SKILL.md` in `~/.claude/skills/yuji-grill` (with the licence file), loaded only on Giovanni's command. The skill's role is "process". It owns sharpening a raw idea into a concrete one and the idea file. It hands software ideas over to [[skill-brainstorming]] (size, programming language, design), and it honours the reply-language rule, plain-language explanations (every technical term explained at first use) and the delegation rule (the cheapest level that can do each step). The idea file is the only output: `IDEA.md` in the project folder if there is one, otherwise `~/dev/ideas/<idea-name>.md`, always in English. [[skill-brainstorming]] reads that file first and treats it as settled.

## Where it sits in the pipeline
Before [[skill-brainstorming]]: grilling sharpens the idea, brainstorming sizes and designs the software.

## Who receives its output
Giovanni (the summary and the idea file) and, for a software idea, [[skill-brainstorming]].

## Steps
1. **Map the design tree.** Claude lays out the idea as a tree in which every decision branches into the decisions that hang off it. The "frontier" is every decision whose prerequisites are settled, so it can be asked without guessing at unheard answers. Six branches must be covered before the session can end: the problem and who has it; how Giovanni will know it worked; the smallest first version; what is explicitly not part of it; the limits (time, money, devices, data protection); the biggest risk.
2. **Round 1 asks the whole frontier**, with no cap. From round 2 on, each round narrows the scope: questions get tighter, never wider. A question that depends on one still open in the same round waits for a later round.
3. **Format of a question.** Numbered across the whole session (F1, F2, ...), titled, worded so that "yes" accepts the recommendation, followed by the recommended answer and one sentence of reason. Technical terms are explained at first use. Claude pushes back, directly but kindly, on an answer that is unclear, contradicts an earlier one or looks unrealistic.
4. **Analysis after every round**, at most 5 lines: what is settled, what is still vague (quoting the vague word), contradictions, scope (what came in, what dropped out), and the goal of the next round. The labels are written in the session's language.
5. **Settled means a number, a real example or a clear boundary.** A point may stay open only when it belongs to a module of the project that can be handled alone later (for example the look of the front end). It then goes into the idea file under "Open" with the module and the step that must settle it.
6. **Facts are Claude's job.** Claude never asks for a fact it can look up: it sends a `haiku` subagent with a short brief and keeps asking the rest of the frontier. Once the idea is clear, the subagent also checks briefly whether something ready-made already solves it. Decisions stay with Giovanni.
7. **Write the idea file** from the first settled answer on and update it after every round, so nothing is lost on `/clear` (the command that empties the conversation). Sections: Idea, Problem and who has it, Success, First version, Not part of it, Limits, Risks, Decisions (each with its question number), Terms, Open.
8. **Stop.** If two rounds in a row settle nothing new, Claude says so and proposes to end. The session is done when the frontier is empty and the six branches are covered: Claude shows a summary and waits for Giovanni's OK, then finishes the idea file. For a software idea it asks whether to continue with [[skill-brainstorming]]; for other ideas it says where the file is. Nothing is built during the session.

## Notes
The skill is adapted, not original: the base is `grilling` from mattpocock/skills (MIT licence, Matt Pocock). The file `LICENSE` in the skill folder carries the licence; it is not copied below. The skill is not in `~/dev/codex-skills` and has no `~/.agents` copy.

### Complete skill source

The following block contains the complete original `SKILL.md`, including its full description and instructions. It is copied exactly as it is; the explanation and Steps above describe it. Giovanni's own words in it are in English and German (the German labels of the analysis are part of the original). The referenced `LICENSE` file is named in the original but is not included in this copy. The fingerprint identifies the entire copied text.

#### Claude: `home:.claude/skills/yuji-grill/SKILL.md`

````skill-source home:.claude/skills/yuji-grill/SKILL.md a4098d6c572b5194cfbb11c6e84fc7416c50fa99a4d177c459bfaddc80f9324e
---
name: yuji-grill
description: "A relentless interview in rounds that turns Giovanni's raw idea (software or not) into a concrete, specific one, written to an idea file as it goes; hands software ideas to brainstorming. Only when Giovanni types /yuji-grill or asks for it by name."
disable-model-invocation: true
---

# yuji-grill

Lineage: origin=adapted; base=mattpocock/skills `grilling` (commit fe3b143, MIT, LICENSE in this folder).

Interop: role = process; owns = sharpening a raw idea into a concrete one and its idea file; hands over to = brainstorming (software ideas: size, language, design); honors = reply-language rule, plain-language explanations, delegation rule (cheapest level per step).

Decided by Giovanni in a grill session on 2026-11-30 (questions F1 to F18).

## Goal

Interview Giovanni until you both share one understanding of the idea, and every part of it is
concrete enough to act on. Questions make the idea real; they never ask for taste or feelings for
their own sake.

## The design tree

Map the idea as a **design tree**: every decision branches into the decisions that hang off it.
The **frontier** is every decision whose prerequisites are already settled: what you can ask now
without guessing at answers you have not heard yet. A question that depends on another question
still open in the same round belongs to a later round.

Every idea must cover at least these branches before the session can end:

1. Which problem it solves, and for whom.
2. How Giovanni will know it worked (success).
3. The smallest first version.
4. What is explicitly not part of it.
5. Limits: time, money, devices, data protection.
6. The biggest risk.

## Rounds

- **Round 1:** ask the whole frontier, with no cap.
- **Round 2 onward:** each round narrows the scope. Questions get tighter, never wider.
- Number questions across the whole session (F1, F2, … continuing in later rounds).
- Each question gets your recommended answer and one short sentence of why. Word each question so
  that "yes" accepts the recommendation. Explain every technical term at its first use, in plain
  language.
- Push back openly, directly but kindly, when an answer is unclear, contradicts an earlier one or
  looks unrealistic.

Format:

```
❓ **F1 – <title>**: <question, may include choices>

➡️ <recommended answer>. <one sentence why>

---
```

## Analysis after every round

Before the next round, show a short analysis (at most 5 lines), then the next round:

```
**Analyse Runde N**
- **Geklärt:** what is now settled.
- **Noch ungenau:** each vague answer, quoting the exact vague word.
- **Widersprüche:** answers that conflict (or "keine").
- **Umfang:** what came in, what dropped out, whether it got narrower.
- **Ziel der nächsten Runde:** what the next round settles.
```

Write the labels in the session's language.

## When an answer counts as settled

An answer is settled only when it holds at least one of: a **number**, a **real example**, or a
**clear boundary** (in / not in). Vague words ("fast", "simple", "nice") are marked in the analysis
and asked again, as what they mean in measurable terms, in the next round.

A point may stay open **only** when it belongs to a specific module of the project that can be
handled on its own later (example: the look of the front end). Then a vague remark is acceptable,
but it goes into the idea file under **Open** with the module and the step that must settle it,
and that step must settle it. Anything else must be settled in this session.

## Facts are your job

Never ask Giovanni for a fact you can look up. When a frontier question needs one (files, tools,
what exists), send a subagent with `model: haiku` and a short brief; ask the rest of the frontier
meanwhile, and hold back only the questions that depend on it. Once the idea is clear enough, also
have it check briefly whether something ready-made already solves the idea, and report what it found.
Decisions are Giovanni's: put each one to them and wait.

## The idea file

Write the idea file from the first settled answer on, and update it after every round, so nothing
is lost on `/clear`. Location: `IDEA.md` in the project folder if one exists, otherwise
`~/dev/ideas/<idea-name>.md`. Write it in English, whatever the session language. Sections:

- **Idea**: one paragraph.
- **Problem and who has it**
- **Success**: how it is measured.
- **First version**
- **Not part of it**
- **Limits**
- **Risks**
- **Decisions**: each settled answer, with its question number.
- **Terms**: words the idea uses, each with a one-line definition.
- **Open**: only module-bound points, each with the module and the step that must settle it.

## Stopping

- If two rounds in a row settle nothing new, say so and propose to end; any remaining points go
  into the file under **Open** (still only module-bound ones; ask about the rest once more).
- The session is done when the frontier is empty and the six branches above are covered:
  1. Show a summary and wait for Giovanni's OK.
  2. Only then finish the idea file.
  3. For a software idea, ask whether to continue with `brainstorming`, which takes the idea file
     as its input. For other ideas, say where the file is.

Do not build anything during the session.
````
