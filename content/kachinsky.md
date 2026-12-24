---
id: kachinsky
title: Kachinsky (strategy game)
aliases: [effect compiler, Effect Lab]
kind: project
project: none
status: active
location: Kachinsky:
fed_by: [project-template, rts-deckbuilder-protocol]
feeds: []
sources: [Kachinsky:data, Kachinsky:docs, Kachinsky:generated, Kachinsky:run, Kachinsky:scenes, Kachinsky:sim, Kachinsky:tests, Kachinsky:themes, Kachinsky:tools, Kachinsky:ui, Kachinsky:view, Kachinsky:.github/workflows/clean-linux.yml, Kachinsky:.github/workflows/quality-gate.yml, Kachinsky:.gitignore, Kachinsky:CLAUDE.md, Kachinsky:DESIGN.md, Kachinsky:IDEA.md, Kachinsky:README.md, Kachinsky:export_presets.cfg, Kachinsky:pipeline-check.toml, Kachinsky:pipeline-check.version, Kachinsky:project.godot]
reviewed: 2026-12-24T15:25Z
---

## What it is
Kachinsky is an original computer game in development (working title). It is a real-time strategy game, which means that both sides command their units at the same time instead of taking turns. Around the battles sits a roguelike run: a chain of battles that starts again after defeat, with new cards collected on the way. It is made with [Godot](https://godotengine.org/), a free program for building games, in its own language GDScript. The state on 2026-12-22 is the first version: a run of two days with four battles, a shop after each battle, 48 original machines and two bosses. Giovanni has played three runs with it. Now the single battle is being improved, and only then three more days follow. On 2026-12-23 Giovanni sent a list of wishes and faults from playing. All of it is built since 2026-12-24, reviewed by three independent instances with real key and mouse events, and in the ready file for playing. No person has played the new state yet. Since 2026-12-24 there is also a trial in a separate copy (`~/dev/Kachinsky-wt/standstill`, started with `versuch.sh`): light machines that shoot from afar stand still for a shorter time before each shot, and the key F4 switches between the times of the game and the short ones. It is thrown away after Giovanni has judged it; the game itself is unchanged.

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
`tools/quality_gate.sh` first lets Godot read the pictures in, which a fresh copy of the repository needs once, then compares the generated code with the sentences, runs the tests, and starts the game without a window for 120 frames.

### Continuous integration
The code is kept in the private GitHub repository `yujideluca/Kachinsky`. A GitHub workflow runs the quality gate there on every push.

### Maintenance
Debt policy and monthly review as in the template (`docs/MAINTENANCE.md`).

## What it does
A run leads through two days. Each day has a small opponent and then a boss, a stronger opponent with a special machine. In a battle the player owns a main station that brings ore, the money of the battle. Cards stand for machines that a station can build for ore. New stations bring more ore and make further cards usable. The battle ends when a main station is destroyed. After it the shop offers two new machines and one improvement for coins. The improvement goes round the cards: the machine that was offered one least often comes next. One lost battle per run may be repeated: it pays 40 coins, and the shop then always has a machine at that price. A battle may also be left once without a penalty. The second time counts as a defeat. The menu of a battle has two buttons for giving up, and both ask once more. A new screen takes no click for 0.3 seconds, so a double click cannot answer the question unread. A battle given up is a defeat like any other. A run given up is gone and does not count, so it unlocks no new machines.

The game starts in full screen; the menus or the key F11 change that, and the choice is saved. The view of the field moves with the arrow keys, with the mouse at the edge of the screen (in full screen), with the middle mouse button held, with a click on the small map, and with a double click in the list of stations. General controls work as in the well-known game StarCraft 2: Escape cancels what was ordered last and pays it back, the menu is on F10, units can patrol or follow another unit, and each station has its own gathering place. Units and stations can be saved on the number keys with Ctrl. With Shift held, orders are done one after the other, for example move, attack, move on, and the way is drawn on the field. Abilities can be part of such a chain. Saved groups are shown above the selection panel and can be clicked. The controls were compared with a full key list of StarCraft 2 on 2026-12-23. Since then the view can also follow a unit, eight views can be saved, keys change the zoom and the speed of the battle, life bars show while a key is held, Y and a click set the gathering place, and Ctrl and S turn the sound off or on. Commands for things this game does not have, such as idle workers or chat, are left out.

Every command has its own field in the keys menu since 2026-12-24, also those that once hung on a fixed Ctrl, Shift or Alt. Going to a saved view of the field and saving it are two fields, for each of eight views. Each of ten groups of units has five fields: select, add, add and take the units out of all other groups, replace, and replace and take out of the others. A field takes any key, alone or with Ctrl, Shift or Alt, or none. At first Ctrl and a number add to a group, Alt and a number add and take out of the others, and Shift and a number replace it. The key F3 selects all stations. When only stations are selected, one of them is the active one: Tab goes from station to station, and cards, upgrades and Escape act on the active one alone, as in StarCraft 2. The parts of the battle display can be moved, and there are two ready arrangements. While parts are being moved, the battle stands still and takes no orders. Holding a key repeats a command, which is called rapid fire, and a small moving picture explains it when it helps. Places nobody has looked at stay dark.

The battle is shown on a three-dimensional field with flat pixel figures. Since 2026-12-24 each machine has its own outline and is drawn in detail from eight directions, with moving wheels, legs or rotors. A station under construction is shown in stages. There are eight colour styles. The player chooses one in the title menu, and the opponent gets another one that contrasts with it. The small map, the flags and the rings under the machines show the same colours. A hit machine flashes white, shots are drawn above the figures, an attack outside the view gives a line and a mark on the small map, a boss is announced in large letters, and a flag marks each gathering place. The game counts clean stutter-steps: shooting, moving while the weapon reloads, and shooting again. In the Effect Lab (key F1) an effect such as "On hit: slow target by 30% for 2s." is turned into code and used at once on the practice fields. In a run it does not count, so that strength comes only from the shop.

## How it does it
The rules run 20 times per second and are kept apart from the picture, so that they can be tested without a window. An order does not wait for the next of these steps: it acts at the click (during the pause, when the battle goes on), and the picture draws each unit a little ahead on the way it is going, then glides back onto the exact position. If the order comes in the last tenth of a second before a shot, the shot leaves at once and the reload becomes longer by the same time. The script `tools/latency.gd` opens the real game and measures how long a click takes until the unit is seen moving. The compiler builds code only from fixed patterns and numbers.

The figures are not painted by hand. Each machine is a small solid model in `themes/bake/`, and the script `tools/bake_sprites.gd` turns the models into pictures in `themes/sprites/`. After a change to a model the script has to run again; with `-- check` it says which pictures are out of date.

A group sent to a point stands with its middle on that point, and every unit gets a place of its own, never in a rock or a station. If the point lies in or beside the group, the units gather there, so two groups close to each other come together. A unit that was pushed aside goes back to its place. No unit on the ground reaches over a wall: large units keep a larger distance and look for ways that are wide enough. The rocks are drawn exactly where units cannot go, and the edge of the field looks like a wall. Flying units cross the rocks, and a jump may lead over one.

Units of the same side slide past each other as if oiled. A walking unit is moved by its own side only sideways and softly, so it keeps its speed. Idle units step out of the way, shooting ones stay, and enemies still block. The script `tools/crowd.gd` measures this in nine crowded situations: how much longer the units need than when each walks alone.

Eight cheap units have special roles since 2026-12-23. They were built after Giovanni noticed that such roles were missing, and entered the game after three runs with the version before. The ability key (V, can be changed) makes Mallet and Mast return home, Cinder and Dowel jump a short way towards the mouse, and Piston and Nail speed up for a moment. Brick and Nail cost about half of a normal unit, and Tack is a very fast unit with a strong gun. No unit was added: these eight were reworked and their old roles are gone. The computer opponent uses the abilities too, and its units that went home hurt stay there until its next attack.

The computer opponent gives its orders the same way as the player and pays the same prices. Since 2026-12-23 it gathers an army before it leaves, guards each attacked station, does not send its boss out alone, takes different ways and times from battle to battle, and may send a small early raid. When a station it attacked is gone, it goes on to the next one; before 2026-12-24 a single enemy it could see but not reach kept its army standing. A further station is a building site for 30 seconds, on both sides: it gives no ore, builds nothing and has no gun. Then it is completely finished at one moment. After the target time both main stations crumble, which means that they lose hit points by themselves. The one of the side that presses less on the other half of the field crumbles faster; destroyed machines and the living army there both count. From then on the clock says whose main station falls first, when and why. After the battle the result says why it ended: shot down, crumbled, both stations fell together and the larger army won, or given up. Clock and result use the same calculation (`fall_cause` in `sim/battle.gd`), so they cannot name different reasons for the same state. Its character stands in `data/opponents.json`: when it builds stations, when it attacks and which machines it buys. It gets less ore than the player, and it knows from the start where the player's main station is. Four levels of difficulty stand in `sim/difficulty.gd`: Easy, Normal, Hard and Brutal change how fast the opponent thinks, attacks and earns, but not what it sees. The player chooses the level at the start of a run. Easy and Normal are open; a run won on Normal opens Hard, and one won on Hard opens Brutal. The script `tools/duel.gd` lets a simple computer player fight each opponent without a window, to see whether it can be beaten in more than one way. The script `tools/playthrough.gd` plays a whole run in the real window and takes pictures. The run is saved after every step, so it goes on after the game was closed. A damaged save file is kept as a copy with the ending `.bad`, and the title screen names it.

## Where it sits in the pipeline
It started from [[project-template]] and uses its quality gate. Since 2026-12-23 the [[rts-deckbuilder-protocol]] describes in which order the game is to be built and how facts about other games are checked. Start it with `godot --path ~/dev/Kachinsky`. The script `tools/export.sh` builds one file for Linux that needs no Godot, and packs it into an archive (`build/kachinsky-linux-x86_64.tar.gz`). Friends get the archive, because a file downloaded alone loses the permission to be started: on Ubuntu a double click on it ended in the message "no app installed".

**Clean Linux systems (2026-12-23).** The workflow `clean-linux` on GitHub unpacks the archive on bare images of Ubuntu, Debian, Fedora, Arch and Linux Mint, starts the game on a virtual screen and fails when the title is not in the picture. It runs when the export changes and every Monday. The first run passed on all five. The game was also started by hand on the real desktops of the same five systems in virtual machines (`docs/CLEAN-LINUX.md` in the repository). Real graphics cards other than the one in Giovanni's laptop, sound and a download through a browser are untested. There is no Windows version yet.

## Who receives its output
[[giovanni]], who plays the first version and decides about the next step.
