---
id: kachinsky-fields
title: Kachinsky: fields
aliases: [Kachinsky maps, battlefields, Hollow, Yard]
kind: reference
project: kachinsky
status: active
location: Kachinsky:tools/wiki_book.gd
fed_by: []
feeds: []
sources: [Kachinsky:data, Kachinsky:run, Kachinsky:sim, Kachinsky:tools/wiki_book.gd]
reviewed: 2026-12-28T17:40Z
---

## What it is
[[kachinsky]] is a strategy game for the computer that is being developed. The fields are the places where the battles are fought. This page says how they differ and how to use them.

## What it does
### Hollow

Hollow is a field of narrow passes with a large round platform in the middle, half closed by two curved walls. All battles of a [[kachinsky-modes|run]] are fought on it. Armies can only come through the pass in the north, the middle platform or the pass in the south. A curved wall also covers each of the free sites on your side. One free station site lies in the middle, and both sides want it.

| Value | Hollow |
| --- | --- |
| Size | 144 x 96 m |
| Free station sites | 5 |
| In the middle | one site |
| Walls | 6 |
| Between the main stations | 131 m in a straight line |
| Used in | [[kachinsky-modes|runs]] and [[kachinsky-modes|practice]] |

**How to use it well**

Look at all passes, because an attack may take any of them. Hold one with a tough front and guns behind it. The site in the middle is worth a lot but is attacked from both sides, so take the sites on your own side first. [[kachinsky-rules|Flyers]] ignore all of this.

### Yard

Yard is an open field of wide platforms with only a few pillars and two short walls. You can choose it in [[kachinsky-modes|practice]]. There are no narrow passes, so attacks may come from any side. Each side has its own free station sites, none lies in the middle.

| Value | Yard |
| --- | --- |
| Size | 144 x 96 m |
| Free station sites | 6 |
| In the middle | no site |
| Walls | 9 |
| Between the main stations | 128 m in a straight line |
| Used in | [[kachinsky-modes|practice]] |

**How to use it well**

Speed and numbers are worth more here, a wall is easily walked around. Keep your army in the middle between your stations and look at the minimap often. Your sites are safer to take early than on Hollow.

### Walls and ways

A field is made of round platforms over a dark void, with a few walls on them. Units on the ground walk around the walls and never leave the floor, [[kachinsky-rules|flyers]] cross both. Your units find the way by themselves. Large machines need wider gaps, so they may take another way than small ones. Walls stop neither sight nor shots.

**How to use it well**

In a narrow pass only the first of an army can fight. Hold one with a tough machine in front and guns behind, and never lead a crowd into one that is held. On open ground do the opposite: come from two sides.

**The fields**

Hollow has narrow passes, Yard is open. Turned upside down each looks the same, so both sides have the same ways and sites. Your own units slide past each other and do not block a pass, enemies do.

### Sight and fog

You see only what is near your own units and stations. The rest of the field lies in fog. Units see 11 m far, stations 14 m. Enemies outside of that are hidden. An enemy station you have seen once stays known. Walls do not block the view. In [[kachinsky-modes|Training]] without an opponent, [[kachinsky-modes|All units]], [[kachinsky-modes|Stutter-step]] and [[kachinsky-modes|Skirmish]] you see everything.

**How to use it well**

Send one cheap, fast unit ahead: knowing what comes decides which card you build. Look at the free places near the enemy too, where a further station may grow.

**The same for both**

The opponent sees by the same rules, on every [[kachinsky-difficulty|level]]. If a unit you attack leaves your sight, yours walk to where it was seen last and stop there.

**After the fall of a main station**

When a side has lost its main station, the other side knows where all its remaining stations are. Nobody has to search for the last one.

## How it does it
Nobody types this page. The script `tools/wiki_export.sh` of the game makes it from the wiki in the game, which reads every number from the data and the rules themselves. After a change of the game the script runs again. Corrections belong into the game (`data/wiki.json` for texts, `data/units.json` for values), not here.

## Where it sits in the pipeline
It belongs to [[kachinsky]]. The other pages of this set: [[kachinsky-units]], [[kachinsky-spark]], [[kachinsky-anvil]], [[kachinsky-longview]], [[kachinsky-opponents]], [[kachinsky-difficulty]], [[kachinsky-modes]], [[kachinsky-rules]], [[kachinsky-controls]].

## Who receives its output
[[giovanni]], who plays the game and decides about it, and every instance of [[claude-code]] that works on it.
