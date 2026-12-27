---
id: rts-deckbuilder-protocol
title: Development protocol for strategy games with a card deck
aliases: [PROTOKOLL.md, rts-deckbuilder-protokoll, fact card]
kind: process
project: kachinsky
status: active
location: rts-deckbuilder-protokoll:PROTOKOLL.md
fed_by: [claude-code]
feeds: [kachinsky]
sources: [rts-deckbuilder-protokoll:PROTOKOLL.md, rts-deckbuilder-protokoll:ABGLEICH-KACHINSKY.md, rts-deckbuilder-protokoll:referenz, rts-deckbuilder-protokoll:versuche, rts-deckbuilder-protokoll:reports, rts-deckbuilder-protokoll:research_notes]
memory: [34f7d3, a93072]
reviewed: 2026-12-27T07:51Z
---

## What it is
This is the written procedure for building a computer game that mixes two kinds of game. The first is real-time strategy: both sides command their units at the same time. The second is the roguelike deckbuilder: a chain of battles that starts again after defeat, in which the player collects cards. The procedure says in which order to work, what must be proven before the next step, and how facts about other games are collected. [[giovanni]] accepted it on 2026-12-23. The game it is meant for is [[kachinsky]].

## Flow
trigger t1: A part of the game is to be built or changed | [[giovanni]]
step s1: A question and a prediction that can turn out wrong are written down
decide d1: Does it rest on a fact about another game?
step s2: A fact card is filled in: value, version, source, certainty
step s3: Only what the question needs is built | [[claude-code]]
step s4: A person plays it for about 20 minutes | [[giovanni]]
decide d2: Is the check at the end of the phase passed?
product p1: The next phase begins
product p2: The cause is looked for before anything more is built

t1 -> s1
s1 -> d1
d1 -yes-> s2
d1 -no-> s3
s2 -> s3
s3 -> s4
s4 -> d2
d2 -yes-> p1
d2 -no-> p2

## What it does
It keeps wrong facts and untested ideas out of the game. A statement such as "as in StarCraft 2" (a well-known strategy game) counts only with a fact card. That is a small table with the question, the value and its unit, the game version, the source, the certainty and what follows for the own game. "Not found" is a valid result.

It also separates two kinds of proof. Automatic tests prove that rules work. Only people who play can show whether the game is understandable and fun.

## Steps
1. **Intention.** One page: the wanted feeling, three main ideas, what does not belong, the length of a battle and of a run.
2. **Feel.** Twenty units on an empty field. Passed when Giovanni goes on playing although there is no goal.
3. **Battle.** One map and one opponent. Passed when the player wants another battle and at least three different plans can win.
4. **Thin run.** Battle, reward, next battle, end. Passed when two runs end with clearly different decks.
5. **Sample in final quality.** Two battles and one boss. Passed when three people who do not know the game finish the first battle without help.
6. **Content.** More units and opponents. Each must force or allow a different plan.
7. **Balance.** No card is a must and none is useless.
8. **Release.** The published package was really started on a fresh system.

In the file the phases are numbered 0 to 7. A phase may be skipped when its proof already exists. Giovanni's decisions in a game always win over the protocol.

## How it does it
The folder has six parts, all in German. `PROTOKOLL.md` holds the rules, the phases and check lists for battle, run, deck, readability and balance. `reports/` holds the collected knowledge in one text. `research_notes/` holds the notes with their sources. `ABGLEICH-KACHINSKY.md` compares Kachinsky, as it was on 2026-12-23, with the protocol and lists ten findings and a comparison of the economy. `referenz/` holds the fact cards. `versuche/` holds one record per trial: question, prediction, what was changed, what was measured, and the decision.

The first fact card (2026-12-24) says how long a shooting ground unit in StarCraft 2 stands still before its shot: on average about 9 % of the time between two shots, without the Thor, a very slow heavy unit. The first trial record belongs to it. It asks whether shooting and walking in Kachinsky feels better when light units that shoot from afar stand still for a shorter time. Scripts measured both versions first. Then [[giovanni]] played both on 2026-12-24 and found the faster one better, so the shorter times were adopted. They become part of Kachinsky with its next version (requirement KA-140, a numbered rule that a test checks).

An important model is Battle Aces, a strategy game that was cancelled in 2025 before its release. Its unit prices come from an archived copy of a fan database. Its economy was read from the counters in gameplay videos on 2026-12-23. For example, a player starts with 400 of each of the two resources, which is exactly the price of one new base, and a new base takes about 60 seconds. How the final score is computed was not found. On 2026-12-25 the size of its battlefield was measured in the same way: a group of small units needs about 28 seconds in a straight line from one main base to the other. This rests on one march in one video. The field is open, with mostly small obstacles. [[kachinsky]] used this for its second battlefield.

Since 2026-12-27 `research_notes/Bilanz-Mathematik/` holds four notes in English about one question: how can a program check by itself whether the units of a game are balanced, that is, worth their price? They collect what other fields know about the same problem. The first covers equations that predict who wins a fight. The second covers game theory, the mathematics of choices against an opponent who also chooses. The third covers ecology, economics, military planning and the rating of players. The fourth covers statistics and ways to avoid false results. Each note says which texts were read in full and what is not verified. For each of them a second reader opened the sources again and listed the corrections. They are the basis of the balance check of [[kachinsky]].

## Where it sits in the pipeline
It comes before the work on [[kachinsky]]: an instance of [[claude-code]] reads it before it plans a change to the game. The ten findings are not yet worked into Kachinsky; for the first one, the trial in a separate copy has ended and its result was adopted. The folder `~/dev/rts-deckbuilder-protokoll` is kept in the private GitHub repository `yujideluca/rts-deckbuilder-protokoll`.

## Who receives its output
[[kachinsky]], and [[giovanni]], who decides at every check whether work goes on.
