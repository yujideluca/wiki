---
id: kachinsky
title: Kachinsky (strategy game)
aliases: [effect compiler, Effect Lab]
kind: project
project: none
status: active
location: Kachinsky:
fed_by: [project-template]
feeds: []
sources: [Kachinsky:.github/workflows/quality-gate.yml, Kachinsky:.gitignore, Kachinsky:CLAUDE.md, Kachinsky:DESIGN.md, Kachinsky:README.md, Kachinsky:data/effects/awl_pin.fx, Kachinsky:data/effects/dash_momentum.fx, Kachinsky:data/effects/patch_post.fx, Kachinsky:data/effects/slab_brace.fx, Kachinsky:data/units.json, Kachinsky:docs/EFFECTS.md, Kachinsky:docs/GAME-DESIGN.md, Kachinsky:docs/MAINTENANCE.md, Kachinsky:docs/REQUIREMENTS.md, Kachinsky:docs/TESTES-AUTOMATIZADOS.md, Kachinsky:docs/TRACEABILITY.md, Kachinsky:docs/adr/0000-template.md, Kachinsky:docs/adr/0001-record-decisions.md, Kachinsky:docs/adr/0002-godot-and-effect-compiler.md, Kachinsky:docs/adr/0003-program-measures-skill-judges.md, Kachinsky:docs/adr/README.md, Kachinsky:generated/effects/awl_pin.gd, Kachinsky:generated/effects/dash_momentum.gd, Kachinsky:generated/effects/patch_post.gd, Kachinsky:generated/effects/slab_brace.gd, Kachinsky:pipeline-check.toml, Kachinsky:pipeline-check.version, Kachinsky:project.godot, Kachinsky:run/skill_tracker.gd, Kachinsky:scenes/main.tscn, Kachinsky:sim/catalog.gd, Kachinsky:sim/effect.gd, Kachinsky:sim/effect_compiler.gd, Kachinsky:sim/unit.gd, Kachinsky:sim/world.gd, Kachinsky:tests/case.gd, Kachinsky:tests/cases/test_battle.gd, Kachinsky:tests/cases/test_effects.gd, Kachinsky:tests/cases/test_scripts.gd, Kachinsky:tests/run_tests.gd, Kachinsky:themes/placeholder.gd, Kachinsky:tools/fx.sh, Kachinsky:tools/fx_compile.gd, Kachinsky:tools/hooks/pre-push, Kachinsky:tools/pipeline-check.sh, Kachinsky:tools/quality_gate.sh, Kachinsky:tools/screens.gd, Kachinsky:ui/effect_lab.gd, Kachinsky:ui/overlay.gd, Kachinsky:view/ground.gdshader, Kachinsky:view/main.gd, Kachinsky:view/sounds.gd, Kachinsky:view/sparks.gd, Kachinsky:view/sprite_factory.gd]
reviewed: 2026-12-22T17:08Z
---

## What it is
Kachinsky is an original computer game in development (working title). It is a real-time strategy game, which means that both sides command their units at the same time instead of taking turns. Around the battles sits a roguelike run: a chain of battles that starts again after defeat, with new cards collected on the way. It is made with [Godot](https://godotengine.org/), a free program for building games, in its own language GDScript. The state on 2026-12-22 is the feel test: 12 original machines that can be selected, moved and sent to attack. Stations, cards and a real computer opponent are not built yet.

## Flow
trigger t1: An effect of a unit has to change | [[giovanni]]
step s1: The effect is written as an English sentence
step s2: The effect compiler reads the sentence
decide d1: Is the sentence understood?
product p2: A message with the line, the column and what was expected; the sentence is corrected and read again
step s4: The compiler writes the code
product p1: The unit behaves as the sentence says

t1 -> s1
s1 -> s2
s2 -> d1
d1 -no-> p2
d1 -yes-> s4
s4 -> p1

## Architecture
### Context
person g: Giovanni — designs and plays the game | [[giovanni]]
person c: Claude Code — builds it | [[claude-code]]
system k: Kachinsky — the game
external t: project-template — the folder it started from | [[project-template]]

g -plays and rewrites effects in-> k
c -builds-> k
t -was copied into-> k

### Containers
person g: Giovanni | [[giovanni]]
store fx: data/effects — effects as English sentences
container co: Effect compiler — turns a sentence into code
container si: sim and run — the rules of the battle, without pictures
container vi: view and ui — picture, sound, controls and the Effect Lab

g -plays and writes sentences in-> vi
g -rewrites sentences in-> fx
fx -is read by-> co
co -gives code to-> si
si -reports events to-> vi

## Engineering practices
How this project follows the golden path of [[project-template]].

### Principles
1. **Rules are free of the engine**: a test refuses pictures, input and engine time in the rule folders.
2. **Requirement, then test, then code**: checked by the traceability step of the gate.
3. **Everything is original and in English**: units, companies, names, map and art are made for this game.

### Decisions
Decision records are in `docs/adr`. The first one of its own chooses Godot with GDScript and effects compiled from English sentences.

### Requirements
KA-1 to KA-14 in `docs/REQUIREMENTS.md`, each with a tagged test.

### Quality gate
`tools/quality_gate.sh` compares the generated code with the sentences, runs the tests, and starts the game without a window for 120 frames.

### Continuous integration
A GitHub workflow is written but has never run: the repository exists only on the laptop so far.

### Maintenance
Debt policy and monthly review as in the template (`docs/MAINTENANCE.md`).

## What it does
It shows a battle on a three-dimensional field with flat pixel figures. It counts clean stutter-steps: shooting, moving while the weapon reloads, and shooting again. In the Effect Lab (key F1) an effect such as "On hit: slow target by 30% for 2s." is turned into code and used at once.

## How it does it
The rules run 20 times per second and are kept apart from the picture, so that they can be tested without a window. The compiler builds code only from fixed patterns and numbers.

## Where it sits in the pipeline
It started from [[project-template]] and uses its quality gate. Start it with `godot --path ~/dev/Kachinsky`.

## Who receives its output
[[giovanni]], who plays the feel test and decides about the next step.
