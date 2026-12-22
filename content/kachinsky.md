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
sources: [Kachinsky:.github/workflows/quality-gate.yml, Kachinsky:.gitignore, Kachinsky:CLAUDE.md, Kachinsky:DESIGN.md, Kachinsky:IDEA.md, Kachinsky:README.md, Kachinsky:data/opponents.json, Kachinsky:data/units.json, Kachinsky:docs/EFFECTS.md, Kachinsky:docs/GAME-DESIGN.md, Kachinsky:docs/MAINTENANCE.md, Kachinsky:docs/REQUIREMENTS.md, Kachinsky:docs/TESTES-AUTOMATIZADOS.md, Kachinsky:docs/TRACEABILITY.md, Kachinsky:docs/adr/0000-template.md, Kachinsky:docs/adr/0001-record-decisions.md, Kachinsky:docs/adr/0002-godot-and-effect-compiler.md, Kachinsky:docs/adr/0003-program-measures-skill-judges.md, Kachinsky:docs/adr/0004-orders-at-the-click.md, Kachinsky:docs/adr/0005-battle-opponent-and-run-in-layers.md, Kachinsky:docs/adr/README.md, Kachinsky:export_presets.cfg, Kachinsky:pipeline-check.toml, Kachinsky:pipeline-check.version, Kachinsky:project.godot, Kachinsky:run/keymap.gd, Kachinsky:run/run_state.gd, Kachinsky:run/skill_tracker.gd, Kachinsky:scenes/main.tscn, Kachinsky:sim/battle.gd, Kachinsky:sim/catalog.gd, Kachinsky:sim/effect.gd, Kachinsky:sim/effect_compiler.gd, Kachinsky:sim/field.gd, Kachinsky:sim/opponent.gd, Kachinsky:sim/unit.gd, Kachinsky:sim/world.gd, Kachinsky:tests/case.gd, Kachinsky:tests/cases/test_battle.gd, Kachinsky:tests/cases/test_effects.gd, Kachinsky:tests/cases/test_field.gd, Kachinsky:tests/cases/test_field_view.gd, Kachinsky:tests/cases/test_flow.gd, Kachinsky:tests/cases/test_hud.gd, Kachinsky:tests/cases/test_keymap.gd, Kachinsky:tests/cases/test_match.gd, Kachinsky:tests/cases/test_opponent.gd, Kachinsky:tests/cases/test_roster.gd, Kachinsky:tests/cases/test_run.gd, Kachinsky:tests/cases/test_scripts.gd, Kachinsky:tests/cases/test_view.gd, Kachinsky:tests/run_tests.gd, Kachinsky:themes/placeholder.gd, Kachinsky:tools/duel.gd, Kachinsky:tools/export.sh, Kachinsky:tools/fx.sh, Kachinsky:tools/fx_compile.gd, Kachinsky:tools/hooks/pre-push, Kachinsky:tools/latency.gd, Kachinsky:tools/pipeline-check.sh, Kachinsky:tools/playthrough.gd, Kachinsky:tools/quality_gate.sh, Kachinsky:ui/coach.gd, Kachinsky:ui/effect_lab.gd, Kachinsky:ui/hud.gd, Kachinsky:ui/hud_layout.gd, Kachinsky:ui/keys_menu.gd, Kachinsky:ui/overlay.gd, Kachinsky:ui/screens.gd, Kachinsky:ui/shop.gd, Kachinsky:view/battle_view.gd, Kachinsky:view/field_view.gd, Kachinsky:view/fog.gdshader, Kachinsky:view/glide.gd, Kachinsky:view/ground.gdshader, Kachinsky:view/main.gd, Kachinsky:view/sounds.gd, Kachinsky:view/sparks.gd, Kachinsky:view/sprite_factory.gd, Kachinsky:view/station_sprites.gd]
reviewed: 2026-12-22T19:26Z
---

## What it is
Kachinsky is an original computer game in development (working title). It is a real-time strategy game, which means that both sides command their units at the same time instead of taking turns. Around the battles sits a roguelike run: a chain of battles that starts again after defeat, with new cards collected on the way. It is made with [Godot](https://godotengine.org/), a free program for building games, in its own language GDScript. The state on 2026-12-22 is the first version: a run of two days with four battles, a shop after each battle, 48 original machines and two bosses. Three more days are planned. So far only the computer has played whole runs, no person.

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
container si: sim — the rules of the battle, without pictures
container op: Opponent — the computer player, sees only what its side sees
container ru: run — days, coins, deck and shop
container vi: view and ui — picture, sound, controls and the Effect Lab

g -plays and writes sentences in-> vi
g -rewrites sentences in-> fx
fx -is read by-> co
co -gives code to-> si
si -reports events to-> vi
op -gives orders to-> si
vi -reports the result of a battle to-> ru

## Engineering practices
How this project follows the golden path of [[project-template]].

### Principles
1. **Rules are free of the engine**: a test refuses pictures, input and engine time in the rule folders.
2. **Requirement, then test, then code**: checked by the traceability step of the gate.
3. **Everything is original and in English**: units, companies, names, map and art are made for this game.

### Decisions
Decision records are in `docs/adr`. The first one of its own chooses Godot with GDScript and effects compiled from English sentences. A later one, architecture decision record (ADR) 0004, makes orders act at the moment of the click. ADR 0005 separates battle, opponent, run and the order of the screens.

### Requirements
The requirements start with KA and stand in `docs/REQUIREMENTS.md`, each with a tagged test.

### Quality gate
`tools/quality_gate.sh` compares the generated code with the sentences, runs the tests, and starts the game without a window for 120 frames.

### Continuous integration
The code is kept in the private GitHub repository `yujideluca/Kachinsky`. A GitHub workflow runs the quality gate there on every push.

### Maintenance
Debt policy and monthly review as in the template (`docs/MAINTENANCE.md`).

## What it does
A run leads through two days. Each day has a small opponent and then a boss, a stronger opponent with a special machine. In a battle the player owns a main station that brings ore, the money of the battle. Cards stand for machines that a station can build for ore. New stations bring more ore and make further cards usable. The battle ends when a main station is destroyed. After it the shop offers two new machines and one improvement for coins. One lost battle per run may be repeated. A battle may also be left once without a penalty. The second time counts as a defeat.

Every key can be changed. The parts of the battle display can be moved, and there are two ready arrangements. Holding a key repeats a command, which is called rapid fire, and a small moving picture explains it when it helps. Places nobody has looked at stay dark.

The battle is shown on a three-dimensional field with flat pixel figures. The game counts clean stutter-steps: shooting, moving while the weapon reloads, and shooting again. In the Effect Lab (key F1) an effect such as "On hit: slow target by 30% for 2s." is turned into code and used at once on the practice fields. In a run it does not count, so that strength comes only from the shop.

## How it does it
The rules run 20 times per second and are kept apart from the picture, so that they can be tested without a window. An order does not wait for the next of these steps: it acts at the click (during the pause, when the battle goes on), and the picture draws each unit a little ahead on the way it is going, then glides back onto the exact position. If the order comes in the last tenth of a second before a shot, the shot leaves at once and the reload becomes longer by the same time. The script `tools/latency.gd` opens the real game and measures how long a click takes until the unit is seen moving. The compiler builds code only from fixed patterns and numbers.

The computer opponent gives its orders the same way as the player and pays the same prices. Its character stands in `data/opponents.json`: when it builds stations, when it attacks and which machines it buys. The script `tools/duel.gd` lets a simple computer player fight each opponent without a window, to see whether it can be beaten in more than one way. The script `tools/playthrough.gd` plays a whole run in the real window and takes pictures. The run is saved after every step, so it goes on after the game was closed.

## Where it sits in the pipeline
It started from [[project-template]] and uses its quality gate. Start it with `godot --path ~/dev/Kachinsky`. The script `tools/export.sh` builds one file for Linux that needs no Godot. That file has run on one laptop only. A test on clean machines is still open, and there is no Windows version yet.

## Who receives its output
[[giovanni]], who plays the first version and decides about the next step.
