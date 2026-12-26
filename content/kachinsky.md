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
reviewed: 2026-12-26T22:03Z
---

## What it is
Kachinsky is an original computer game in development (working title). It is a real-time strategy game, which means that both sides command their units at the same time instead of taking turns. Around the battles sits a roguelike run: a chain of battles that starts again after defeat, with new cards collected on the way. It is made with [Godot](https://godotengine.org/), a free program for building games, in its own language GDScript. The state on 2026-12-22 is the first version: a run of two days with four battles, a shop after each battle, 48 original machines and two bosses. Giovanni has played three runs with it. Now the single battle is being improved, and only then three more days follow. On 2026-12-23 Giovanni sent a list of wishes and faults from playing. All of it is built since 2026-12-24, reviewed by three independent instances with real key and mouse events, and in the ready file for playing. Giovanni played that state on 2026-12-24 and sent nine more wishes: another rule for victory, changing opponents, visible healing, rapid fire at the mouse and others. They are built and are described below. They were tried with real key and mouse events in the real window, but no person has played them yet. In a trial in a separate copy, light machines that shoot from afar stood still for a shorter time before each shot; Giovanni preferred this, so the game has the shorter times now.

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
Decision records are in `docs/adr`. The first one of its own chooses Godot with GDScript and effects compiled from English sentences. A later one, architecture decision record (ADR) 0004, makes orders act at the moment of the click. ADR 0005 separates battle, opponent, run and the order of the screens. ADR 0006 gives each opponent with a strategy its own small program part on top of the ordinary opponent. ADR 0007 makes the pages of the wiki in the game from the rules and data themselves.

### Requirements
The requirements start with KA and stand in `docs/REQUIREMENTS.md`, each with a tagged test.

### Quality gate
`tools/quality_gate.sh` first lets Godot read the pictures in, which a fresh copy of the repository needs once, then compares the generated code with the sentences, runs the tests, and starts the game without a window for 120 frames.

### Continuous integration
The code is kept in the private GitHub repository `yujideluca/Kachinsky`. A GitHub workflow runs the quality gate there on every push.

### Maintenance
Debt policy and monthly review as in the template (`docs/MAINTENANCE.md`).

## What it does
A run leads through two days. Each day has a small opponent and then a boss, a stronger opponent with a special machine. In a battle the player owns a main station that brings ore, the money of the battle. Cards stand for machines that a station can build for ore. New stations bring more ore and make further cards usable. The fall of a main station alone does not end the battle. A side wins when the opponent gives up, when all structures of the opponent are destroyed, or when it has more structures three minutes after the target time (with the same number, the more valuable army decides). The last station cannot be given back. Every battle begins with the widest view of the field. After it the shop offers two new machines and one improvement for coins. The improvement goes round the cards: the machine that was offered one least often comes next. One lost battle per run may be repeated: it pays 40 coins, and the shop then always has a machine at that price. A repeated battle has the same opponent. Otherwise the opponents and the machines in their decks are drawn anew for each run. A battle may also be left once without a penalty. The second time counts as a defeat. The menu of a battle has two buttons for giving up, and both ask once more. A new screen takes no click for 0.3 seconds, so a double click cannot answer the question unread. A battle given up is a defeat like any other. A run given up is gone and does not count, so it unlocks no new machines.

The game starts in full screen; the menus or the key F11 change that, and the choice is saved. The view of the field moves with the arrow keys, with the mouse at the edge of the screen (in full screen), with the middle mouse button held, with a click on the small map, and with a double click in the list of stations. A double press on the key of a group moves it to where most units of the group are. General controls work as in the well-known game StarCraft 2: Escape cancels what was ordered last and pays it back, the menu is on F10, units can patrol or follow another unit, and each station has its own gathering place. Units and stations can be saved on the number keys with Ctrl. With Shift held, orders are done one after the other, for example move, attack, move on, and the way is drawn on the field. Abilities can be part of such a chain. Saved groups are shown above the selection panel and can be clicked. The controls were compared with a full key list of StarCraft 2 on 2026-12-23. Since then the view can also follow a unit, eight views can be saved, keys change the zoom and the speed of the battle, life bars show while a key is held, Y and a click set the gathering place, and Ctrl and S turn the sound off or on. Commands for things this game does not have, such as idle workers or chat, are left out.

Every command has its own field in the keys menu since 2026-12-24, also those that once hung on a fixed Ctrl, Shift or Alt. Going to a saved view of the field and saving it are two fields, for each of eight views. Each of ten groups of units has five fields: select, add, add and take the units out of all other groups, replace, and replace and take out of the others. Each command has a second field too. A field takes any key, mouse button or turn of the wheel, alone or with Ctrl, Shift or Alt, or none; the actions of the mouse have fields as well. At first Ctrl and a number add to a group, Alt and a number add and take out of the others, and Shift and a number replace it. The key F3 selects all stations. When only stations are selected, one of them is the active one: Tab goes from station to station, and cards, upgrades and Escape act on the active one alone, as in StarCraft 2. Stations saved in a group lie on each other like layers: Tab brings the next one to the top, as Ctrl and Tab do with the pages of a web browser, the group remembers it, and a double press looks at the top one. The parts of the battle display can be moved, and there are two ready arrangements. While parts are being moved, the battle stands still and takes no orders. Rapid fire means that the key of an ability with a target is at the same time the click at the mouse, and that holding it repeats this. It can be switched on or off for each such ability; when it is off, the key aims and a click fires. Holding the key of a unit card goes on ordering. A small moving picture explains both when it helps. Places nobody has looked at stay dark.

The battle is shown on a three-dimensional field with flat pixel figures. Since 2026-12-24 each machine has its own outline and is drawn in detail from eight directions, with moving wheels, legs or rotors. A station under construction is shown in stages. There are eight colour styles. The player chooses one in the title menu, and the opponent gets another one that contrasts with it. The small map, the flags and the rings under the machines show the same colours. A healing machine such as Patch walks by itself to a hurt machine near it, even to a single one, and a green beam, a green cross and a green frame around the life bar show the healing. In the rules healing is damage with a minus sign. A hit machine flashes white, shots are drawn above the figures, an attack outside the view gives a line and a mark on the small map, a boss is announced in large letters, and a flag marks each gathering place. The game counts clean stutter-steps: shooting, moving while the weapon reloads, and shooting again. In the Effect Lab (key F1) an effect such as "On hit: slow target by 30% for 2s." is turned into code and used at once on the practice fields. In a run it does not count, so that strength comes only from the shop.

Since 2026-12-25 there is a first opponent with a strategy of its own: **Night Shift**. Its strategy is constant pressure. It gathers in front of the player's base instead of at home, attacks in one round after the other, often at two places at once, and builds new stations behind its attacks. When three rounds in a row went badly, it pauses once, changes to sturdier machines and comes back with one large attack. It is found in the title menu under Practice, with the start decks of the three companies and four levels, and not yet in a run; nothing is saved from such a battle. Since 2026-12-26 it is one of the choices of the training. After the battle one sentence tells its plan. Giovanni played it, called it great fun on all levels and "intense but not impossible", and named the strategy without being told.

Since the evening of 2026-12-26 there are seventeen more opponents of this kind, 18 with Night Shift. They follow strategies of six well-known StarCraft 2 players, three for each player. Each strategy was seen in at least two real matches; the notes are in `docs/players/`. The names of the players never appear in the game. Some examples: Front Desk runs in with the very first swarm, Quiet Room lets the player run into its guns and strikes back, and Post Room sends flyers to wherever the player's army is not. When its plan fails, each of them has one other plan. Before a battle the menu shows only a harmless sentence, and after it one sentence names the plan. They can be chosen in the training, not yet in a run. No person has played them yet.

On the same day eleven units were added, so there are 59 without the two boss machines: Squall, Tripod, Bobbin, Trivet, Rampart, Stamper, Mainspring, Squib, Lancet, Vault and Tether. Giovanni wanted every kind of unit of the game Battle Aces to have a counterpart here. Names, looks and values are the game's own. Three rules came with them: Tripod must set up after walking before it can fire, Trivet and Rampart dig in beside a station, and Squib is used up by its own hit.

Since 2026-12-25 there are two battlefields of the same size. **Hollow** has narrow passes and one place for a station in the middle that both sides want. **Yard** is open ground with small rocks and three free places for stations on each side, so an attack can come from many directions. In a practice battle the player chooses the field, each shown with a small picture; the battles of a run are still on Hollow. Walking from one main station to the other takes about 29 seconds on both.

Since 2026-12-26 the title menu has a **training** under Practice, because Giovanni wanted to try all computer opponents and test units. One screen offers all 31 opponents (nine small ones, four bosses and the 18 with a plan) or none, the day, the level, the battlefield and the deck, also an own deck of one to seven units. The smaller modes All units, Stutter-step and Skirmish are whole battles now and show the same display as every other battle. In a training and in All units there is a panel called Training tools. It puts squads of any unit, and both boss machines, on the field for either side, up to 120 figures each. It also sets their rank, gives ore, removes units and tells enemies without a leader to stand still, defend or attack. An opponent in a training plays by the same limit of 40 figures as in a run. Nothing from a training is saved except the last choice. No person has played it yet. A run and a training begin with the same three cards of a company, because Giovanni wanted no difference between them: Longview has Pelter, Awl and Patch, Spark has Burr, Grinder and Flit, and Anvil, which only the training offers, has Slab, Rake and Thistle. Grinder came in because Spark had nothing that hits several enemies at once. Boss machines are never offered to the player as cards, neither in the shop nor in a deck, because Giovanni wants them to belong to the opponents; only the training tools can place one.

Since 2026-12-25 the game has a wiki of its own, modelled on this one. A button in every main menu (title, practice, training, before and after a battle, battle menu, shop), the key F12, and a small question mark on each card in the shop open it. The button got a whole line of its own on 2026-12-26, because Giovanni found F12 too hidden. Its first view is a globe that the mouse turns and the wheel zooms, with one dot for each page: units, companies, opponents, fields, rules, the run and the controls. Four boxes below explain the dot under the mouse, and for a unit two of them show what it is good and weak against. A search finds pages by name and by words in their text, and the articles are full of links. In a battle the wiki opens at the selected unit, an enemy too, and the battle stands still until it is closed. It does not give away the plan or the cards of Night Shift. Giovanni tried it on 2026-12-26 and found some pages too far apart and not all connections visible. Since then linked pages lie close together on one side of the globe, and a right click or the button Connections gathers all neighbours of a page around it, each with its name and a line. What a player needs to know is written into this wiki as part of the work: a test fails when the rules changed after the wiki was last read against them.

## How it does it
The rules run 20 times per second and are kept apart from the picture, so that they can be tested without a window. An order does not wait for the next of these steps: it acts at the click (during the pause, when the battle goes on), and the picture draws each unit a little ahead on the way it is going, then glides back onto the exact position. If the order comes in the last tenth of a second before a shot, the shot leaves at once and the reload becomes longer by the same time. The script `tools/latency.gd` opens the real game and measures how long a click takes until the unit is seen moving. The compiler builds code only from fixed patterns and numbers.

The figures are not painted by hand. Each machine is a small solid model in `themes/bake/`, and the script `tools/bake_sprites.gd` turns the models into pictures in `themes/sprites/`. After a change to a model the script has to run again; with `-- check` it says which pictures are out of date.

A group sent to a point stands with its middle on that point, and every unit gets a place of its own, never in a rock or a station. If the point lies in or beside the group, the units gather there, so two groups close to each other come together. A unit that was pushed aside goes back to its place. No unit on the ground reaches over a wall: large units keep a larger distance and look for ways that are wide enough. The rocks are drawn exactly where units cannot go, and the edge of the field looks like a wall. Flying units cross the rocks, and a jump may lead over one.

Units of the same side slide past each other as if oiled. A walking unit is moved by its own side only sideways and softly, so it keeps its speed. Idle units step out of the way, shooting ones stay, and enemies still block. The script `tools/crowd.gd` measures this in nine crowded situations: how much longer the units need than when each walks alone.

Eight cheap units have special roles since 2026-12-23. They were built after Giovanni noticed that such roles were missing, and entered the game after three runs with the version before. The ability key (V, can be changed) makes Mallet and Mast return home, Cinder and Dowel jump a short way towards the mouse, and Piston and Nail speed up for a moment. Brick and Nail cost about half of a normal unit, and Tack is a very fast unit with a strong gun. No unit was added: these eight were reworked and their old roles are gone. The computer opponent uses the abilities too, and its units that went home hurt stay there until its next attack. After its use an ability has to recharge. Since 2026-12-26 its button fills from below meanwhile, and a full, bright button means that it is ready.

Both battlefields stand in `sim/field.gd`. A battle carries its own field with the places for stations, the rocks and the ways over which an opponent leads its army; the rules, the opponents and the picture ask that field. In 144 battles without a window on each field, played on 2026-12-26 with the present unit values, Night Shift won 37 % on Yard and 33 % on Hollow. No person has played on Yard yet.

The computer opponent gives its orders the same way as the player and pays the same prices. Since 2026-12-23 it gathers an army before it leaves, guards each attacked station, does not send its boss out alone, takes different ways and times from battle to battle, and may send a small early raid. When a station it attacked is gone, it goes on to the next one; before 2026-12-24 a single enemy it could see but not reach kept its army standing. A further station is a building site for 30 seconds, on both sides: it gives no ore, builds nothing and has no gun. Then it is completely finished at one moment. The opponent gives up when it can no longer win (`sim/surrender.gd`). Once a second it compares the armies with Lanchester's square law, a formula in which the strength of an army is its hit points times its damage. Then it works out the next two minutes, in which new machines arrive one after the other. A logistic regression, a formula that turns several numbers into a chance, was learned from 2,400 computer battles. If the chance stays below a limit for 8 seconds, the opponent gives up. It uses only what its own side has seen. In battles that were kept out of the learning it gave up 9 of 517 that were still won, and recognised 1,456 of 1,609 lost ones (learned again on 2026-12-26 with all 59 units). The script `tools/train_surrender.sh` learns the numbers again and writes `data/surrender.json`; this is needed after a change to the strength of machines or opponents. After the battle the result says why it ended: given up, all structures destroyed, more structures, or the larger army when the time ran out. Its character stands in `data/opponents.json`: when it builds stations, when it attacks and which machines it buys. It gets less ore than the player, and it knows from the start where the player's main station is. Four levels of difficulty stand in `sim/difficulty.gd`: Easy, Normal, Hard and Brutal change how fast the opponent thinks, attacks and earns, but not what it sees. The player chooses the level at the start of a run. Easy and Normal are open; a run won on Normal opens Hard, and one won on Hard opens Brutal. The script `tools/duel.gd` lets a simple computer player fight each opponent without a window, to see whether it can be beaten in more than one way. The script `tools/playthrough.gd` plays a whole run in the real window and takes pictures. The run is saved after every step, so it goes on after the game was closed. A damaged save file is kept as a copy with the ending `.bad`, and the title screen names it.

Night Shift stands in `sim/pressure.gd`, its numbers in `data/strategies.json`. The script `tools/tune.py` plays many battles without a window against computer players that stand in for a person, and counts wins, attacks and pauses. In 144 such battles on Hollow Night Shift won 33 %, just before and just after the change of two units on 2026-12-26. Three of the number goals set before were missed; they are listed in the design document in `docs/`, and the numbers stay because Giovanni liked the way it plays. `tools/play_practice.gd` plays a practice battle in the real window with key and mouse events. Tools that open the game window refuse to start unless the sound is switched off.

The seventeen other opponents with a plan are not programs of their own. Each is written down in `data/strategies.json` as a list of phases: which units to buy, when to build stations, where the army goes, and what ends the phase. One program, `sim/plan.gd`, carries out all of them, and `sim/strategist.gd` holds what they share with Night Shift. The reason is in `docs/adr/0008-strategies-as-written-plans.md`. Each played 27 or 54 battles without a window on Hollow, on Normal, against three computer players that stand in for a person. The goal was to win about 60 % or more against at least one of them and about 40 % or less against at least one. Fourteen met it, Second Office and Head Office just missed it, and Back Office is a little too strong. The table is in `docs/2026-12-26-plan-opponents-design.md`. Four of them were also played by the script in the real window.

The training stands in `run/training.gd`, which turns the choice on the screen into the settings of a battle. The tools are ordinary commands of the battle in `sim/battle.gd` and are refused where the battle does not allow them, so they cannot be used in a run. `run/drill_foe.gd` leads enemies that have no opponent. `tools/play_training.gd` and `tools/play_tools.gd` play all of it in the real window with key and mouse events. With 240 figures fighting, the second one measured about 40 pictures a second on Giovanni's laptop.

No number in the wiki of the game is typed. `run/wiki.gd` makes the pages from the unit values, the rules and the keys that are set now, and `data/wiki.json` holds only the words. A test fails when somebody writes a digit into them, or when a new unit or command has no page. What a unit is good and weak against is measured: `tools/duel_table.gd` lets the 55 fighting units fight each other for the same amount of ore and writes `data/duels.json`. It has to run again after a change of units or effects, and a test asks for it. The duels are on open ground and say nothing about skill or mixed armies. `tools/play_wiki.gd` uses the wiki in the real program with key and mouse events.

The design document names which unit should beat which. Since 2026-12-26 a test holds these pairs: in duels in which both sides have units for the same amount of ore, the named one must win. Three pairs did not hold at first, so Giovanni had two units changed. The Slab, a heavy machine for the front line, now also hits what stands within 0.3 m of its target, and the Lobber, a gun with long reach, fires every 2.7 seconds instead of every 3. The results of all duels stand in `data/duels.json`; after a change of units `tools/duel_table.gd` measures them again. No person has played with the new values yet.

Machines that fight at close range, such as Burr or Slab, need a moment after they stop running. Since 2026-12-26 the time from the stop to the hit is 15 % longer than the time between two of their hits, also at the first attack. Giovanni chose this, knowing that a target that keeps walking is then no longer hit. A step of up to 0.3 m, as when machines push each other in a crowd, does not count as running. The rule stands in `sim/world.gd`. To keep the pairs above, Burr, Bumper and Sledge got more health. One battle was played with it in the real window by the script; no person has played it yet.

## Where it sits in the pipeline
It started from [[project-template]] and uses its quality gate. Since 2026-12-23 the [[rts-deckbuilder-protocol]] describes in which order the game is to be built and how facts about other games are checked. Start it with `godot --path ~/dev/Kachinsky`. The script `tools/export.sh` builds one file for Linux that needs no Godot, and packs it into an archive (`build/kachinsky-linux-x86_64.tar.gz`). Friends get the archive, because a file downloaded alone loses the permission to be started: on Ubuntu a double click on it ended in the message "no app installed".

**Clean Linux systems (2026-12-23).** The workflow `clean-linux` on GitHub unpacks the archive on bare images of Ubuntu, Debian, Fedora, Arch and Linux Mint, starts the game on a virtual screen and fails when the title is not in the picture. It runs when the export changes and every Monday. The first run passed on all five. The game was also started by hand on the real desktops of the same five systems in virtual machines (`docs/CLEAN-LINUX.md` in the repository). Real graphics cards other than the one in Giovanni's laptop, sound and a download through a browser are untested. There is no Windows version yet.

## Who receives its output
[[giovanni]], who plays the first version and decides about the next step.
