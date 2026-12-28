---
id: kachinsky-difficulty
title: Kachinsky: levels of difficulty
aliases: [Kachinsky difficulty, Easy Normal Hard Brutal]
kind: reference
project: kachinsky
status: active
location: Kachinsky:tools/wiki_book.gd
fed_by: []
feeds: []
sources: [Kachinsky:data, Kachinsky:run, Kachinsky:sim, Kachinsky:tools/wiki_book.gd]
reviewed: 2026-12-28T13:34Z
---

## What it is
[[kachinsky]] is a strategy game for the computer that is being developed. The game has four levels of difficulty. This page shows side by side what each one changes.

## What it does
### The levels side by side

Normal is the measure: 112 % means a little more than on Normal, 70 % of a time means faster.

| What | Easy | Normal | Hard | Brutal |
| --- | --- | --- | --- | --- |
| Ore they earn | 75 % | 100 % | 112 % | 155 % |
| Health and damage of their units and their main station | 90 % | 100 % | 105 % | 110 % |
| Health and damage of their boss | 80 % | 100 % | 115 % | 130 % |
| Time between two decisions | 180 % | 100 % | 70 % | 45 % |
| Time until the first attack | 160 % | 100 % | 95 % | 90 % |
| Time between two attacks | 140 % | 100 % | 85 % | 70 % |
| Size of the first attack | 80 % | 100 % | 115 % | 130 % |
| Growth from attack to attack | 60 % | 100 % | as Normal | as Normal |
| Time until their upgrades | 140 % | 100 % | 85 % | 70 % |
| Strength below which they turn back | 85 % | 100 % | 110 % | 120 % |

### Levels of difficulty

Before a run you choose how strong the opponents are: Easy, Normal, Hard or Brutal. A level changes how fast an opponent thinks, how early and how strongly it attacks and how much it earns. It never lets it see more. The table above has the numbers.

**What is open**

Easy and Normal are open from the start. A run won on Normal opens Hard, and one won on Hard opens Brutal. In [[kachinsky-modes|practice]] all are open.

**How to use it well**

Learn the keys on Easy. Go on to Normal when you spend your ore without thinking about it. The game is made for Normal.

**The levels**

| Level | What it is like |
| --- | --- |
| Easy | For a first battle: they come later, in smaller groups, and think slowly. |
| Normal | The game as it is meant. Scout, expand and strike at the right moment. |
| Hard | They think faster, earn more and pick their fights better. |
| Brutal | Much more ore, no pause and hardly a mistake. For those who want to lose. |

### Easy

Easy is one of the levels of difficulty. For a first battle: they come later, in smaller groups, and think slowly.

| Value | Easy |
| --- | --- |
| Open | from the start |
| In practice | always open |

**Also different**

On this level the opponents of a run do not send the small early raid at the place of your first further station.

### Normal

Normal is one of the levels of difficulty. The game as it is meant. Scout, expand and strike at the right moment.

| Value | Normal |
| --- | --- |
| Open | from the start |
| In practice | always open |

### Hard

Hard is one of the levels of difficulty. They think faster, earn more and pick their fights better.

| Value | Hard |
| --- | --- |
| Open | after a run won on Normal |
| In practice | always open |

### Brutal

Brutal is one of the levels of difficulty. Much more ore, no pause and hardly a mistake. For those who want to lose.

| Value | Brutal |
| --- | --- |
| Open | after a run won on Hard |
| In practice | always open |

## How it does it
Nobody types this page. The script `tools/wiki_export.sh` of the game makes it from the wiki in the game, which reads every number from the data and the rules themselves. After a change of the game the script runs again. Corrections belong into the game (`data/wiki.json` for texts, `data/units.json` for values), not here.

## Where it sits in the pipeline
It belongs to [[kachinsky]]. The other pages of this set: [[kachinsky-units]], [[kachinsky-spark]], [[kachinsky-anvil]], [[kachinsky-longview]], [[kachinsky-opponents]], [[kachinsky-fields]], [[kachinsky-modes]], [[kachinsky-rules]], [[kachinsky-controls]].

## Who receives its output
[[giovanni]], who plays the game and decides about it, and every instance of [[claude-code]] that works on it.
