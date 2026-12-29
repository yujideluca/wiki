---
id: kachinsky-controls
title: Kachinsky: controls and keys
aliases: [Kachinsky keys, Kachinsky shortcuts]
kind: reference
project: kachinsky
status: active
location: Kachinsky:tools/wiki_book.gd
fed_by: []
feeds: []
sources: [Kachinsky:data, Kachinsky:run, Kachinsky:sim, Kachinsky:tools/wiki_book.gd]
reviewed: 2026-12-29T14:43Z
---

## What it is
[[kachinsky]] is a strategy game for the computer that is being developed. How the game is played with mouse and keyboard, and a list of all commands. The keys are those the game has when it is new; a key you changed stands in the keys menu of the game.

## What it does
### Selecting

You give orders to what is selected. Selected units have a ring, and their panel is at the bottom of the display. A click takes one unit, a drawn box takes all units in it (Left click). A double click takes all of the same kind in the window, and so does the command Select all of this kind (Ctrl + Left click). Another command adds single ones or takes them out (Shift + Left click).

**Quick ways**

The whole army (F2), all stations (F3) and the main station (F4) each have a key. Press one twice quickly and the view goes there.

**Layers**

With several kinds selected, the panel shows them as a stack with tabs, those with an ability first. All are on top at first. Next in the selection (Tab) or a click on a tab puts one kind on top: its units are bright, the others darker. On a key that several abilities share, only the kind on top acts, see keys of abilities. Orders to walk still go to all.

**Single units in the panel**

Under the tabs stands every selected unit with its health. A click (Left click) keeps only this one. With the commands for a whole kind it alone stays (Ctrl + Left click) or leaves (Ctrl + Shift + Left click), and one unit can be taken out (Shift + Left click).

**Looking at an enemy**

A click on an enemy shows its values. You cannot give it orders.

**How to use it well**

Boxes take units and leave stations out, so you can draw them near your base without fear. Store what you need again as a group. To thin out a selection, keep only one kind (D).

### Control groups

A group is a selection you have stored on a number key. There are 10. Select units and add them to the group (Ctrl + 1). Call it later with its number (1). Press the number twice quickly and the view goes there. Stations can be in a group too.

**Other ways to store**

You can replace what is in it (Shift + 1), or add units and take them out of all other groups (Alt + 1). The keys here are those of the first group, the others have their own number.

**Layers of a group**

A group with several kinds or stations has layers. Next in the selection (Tab) changes the one on top, and the group remembers it.

**How to use it well**

Put the front line and the guns into different groups, so that you can move the guns alone. One group for your stations lets you build while you look at a fight.

### Orders

Orders tell the selected units what to do. Without one they stand and fight whoever comes near. A click with the order button (Right click) walks to a place, attacks an enemy or follows one of your units. Units that only walk do not fight on the way, and that is how armies are lost.

**Attack-move**

Give the command Attack-move (A), then click a place. The units walk there and fight everybody they meet. This is the order for every attack. Units without a weapon that help others look for your own units instead: sent alone, they stop at the first ones that stand or fight on the way and stay with them. A plain move takes them past.

**Stay and wait**

Hold position (H) keeps units exactly where they are, they only hit what is in reach. Stop (S) ends an order. Patrol (P) sends them to and fro between here and a place.

**When they are shot**

A unit without an order that is hit from far away goes for the attacker, and those within 5 m help. After that they come back. They do not walk a long way round a [[kachinsky-fields|wall]] or a [[kachinsky-fields|chasm]] to get at somebody they only see across it; your own order still leads all the way. Units on hold stay.

**How to use it well**

Attack-move to the front, then give single orders only where they matter: a click on a healer or a big gun, or a walk away for a hurt machine.

### Orders one after another

Hold Shift while you give an order, and it waits until the ones before it are done. Units can keep up to 16 waiting orders. A line shows the way. An order without Shift clears them all.

**What can wait**

Walking, attack-moves, attacks, patrols and [[kachinsky-rules|abilities]]. The way of new units from the gathering place can have several points too.

**How to use it well**

Send a scout around the field with a few clicks and forget it. Or name several targets in a row, so that your guns do not stand idle after the first.

### Gathering place

The gathering place is where new units walk to. A small flag shows it on the field and on the minimap. With only stations selected, or nothing, a click with the order button (Right click) sets it. At any time there is the command Gathering place (Y), then a click. If you name one of your units, new ones follow it.

**One or all**

With stations selected it counts for those, otherwise for all. New units go there with an attack-move, so they fight on the way.

**How to use it well**

Set it in front of your stations on the side the enemy comes from, but in reach of their guns. A place too far ahead brings new units to the enemy one by one.

### Camera and saved views

The camera shows a part of the field, the minimap all of it. You can move it, let it follow units and store places. Push the mouse against the edge of the screen in full screen, drag the field with the command Move the view (Middle click), use the camera keys (Left), or click on the minimap.

**Saved views**

There are 8. Store the present place (Ctrl + F5) and return to it later (F5). The keys here are those of the first one.

**Jumping to what matters**

The last alert (Space) shows where you are under attack, pressed again it goes to the one before. Look at the selection (Ctrl + F), follow it (Ctrl + Shift + F), or go from station to station (Backspace).

**Zoom**

A battle begins in the wide view. Zoom in (PageDown) and out (PageUp).

**How to use it well**

Store one view for your base and one for the place where you fight. Two keys are faster than any scrolling.

### Keys of abilities

Abilities can share one key, or each can have its own. You can mix both. In the keys menu every ability has two fields. An empty first field means the key of Ability (V); a second key works besides. When several abilities of the selection share a key, the layer on top uses its own, and Next in the selection (Tab) brings the next layer to the top. An ability that is alone on its key works for the whole selection at once, whatever is on top.

**What the buttons show**

Each ability in the selection has its button with its key. A bright one is what the key does now. A darker one waits for its layer: go there (Tab) or click the button, which works at once.

**All layers on top**

Then a shared key first takes those that change the state of the unit itself, all at once. Next come the others that can be repeated, one unit for each press. A [[kachinsky-rules|switch]] comes only when there are no others, and going home last of all.

**How to use it well**

Give a key of its own to what you need in the middle of a fight, such as a jump. Leave on the shared key what you use rarely. If you like few keys, leave everything on Ability and change the layer.

### Rapid fire

Rapid fire means: hold a key, and the command is given again and again. It works for unit cards and for [[kachinsky-rules|abilities]]. After 0.25 seconds the key begins to repeat, then once every 0.06 seconds.

**With cards**

Hold a card key and the station gets one order after the other, as long as you have the ore.

**With abilities**

The key is also the click: it acts where the mouse is. Hold it and sweep over the enemies, and one unit after the other uses its ability. Each ability that needs a target or a place has its own switch in the keys menu. Switched off, the key only aims and a click fires. A [[kachinsky-rules|switch]] turns only once for each press.

**How to use it well**

Switch it off for an ability you want to place with care. Leave it on for those you use in a crowd.

### Pause and speed

You can stop a battle at any time and also let it run slower or faster. Pause (F9) stops it. You can still look around and give orders to your units, which act when the battle goes on. Slower (Num -) and faster (Num +) change its speed.

**How to use it well**

Pause when two things happen at once, give your orders and go on. Pausing costs nothing, and slower battles are a good way to learn. A menu stops the battle too, but takes no orders.

### The display

The display is everything that lies over the field: minimap, selection, cards, [[kachinsky-rules|ore]], stations and clock. The minimap shows the field in its own shape, your units and the enemies you see. [[kachinsky-fields|Rich sites]] have a ring of their own there, and the list of stations says which of yours earns double. A click looks there, the order button (Right click) sends the selected units. The clock shows the battle time and the target time, or how the battle ends when it has none. A card shows its key and its price.

**Reports**

A line and a mark on the minimap tell you when something is attacked outside of your view. A banner announces the [[kachinsky-opponents|boss]]. Short hints appear at most once each.

**Tools**

In a [[kachinsky-modes|training]] and in [[kachinsky-modes|All units]] there is one more panel, the [[kachinsky-modes|training tools]].

**Life bars**

Hold a key to see the health of all units (Apostrophe), only yours (BackSlash) or only theirs (BracketRight).

**Moving it**

Open the menu of a battle (F10) and choose "Move the display". Then drag the panels, and change their size with the wheel. There are ready arrangements to start from.

**How to use it well**

Look at three things in turn: your ore, the minimap, the clock. If the ore grows, build. If the minimap shows a mark, go there.

### All keys

These are all commands of the game with the key each has in a new game. The pages Selecting, Orders, Control groups and Camera and saved views explain how to use them. The keys menu changes them, from the title or from the menu of a battle (F10). Each command has two fields, a key and a second key. Any key or mouse button fits, alone or with Ctrl, Shift or Alt.

**How to use it well**

Learn few at first: the first cards, attack-move (A), the whole army (F2) and a new station (B). Put what you use most where your hand lies. If you give a key to a new command, the old one loses it, and the menu says so.

**Unit cards**

| Command | Key | What it does |
| --- | --- | --- |
| Unit card 1 | Q | Orders the squad of the card at this place of your deck. Hold it to order more. |
| Unit card 2 | W | Orders the squad of the card at this place of your deck. Hold it to order more. |
| Unit card 3 | E | Orders the squad of the card at this place of your deck. Hold it to order more. |
| Unit card 4 | R | Orders the squad of the card at this place of your deck. Hold it to order more. |
| Unit card 5 | T | Orders the squad of the card at this place of your deck. Hold it to order more. |
| Unit card 6 | F | Orders the squad of the card at this place of your deck. Hold it to order more. |
| Unit card 7 | G | Orders the squad of the card at this place of your deck. Hold it to order more. |

**Orders**

| Command | Key | What it does |
| --- | --- | --- |
| Attack-move | A | Then click: the selected units walk there and fight everybody they meet. |
| Move (then click) | M | Then click: they only walk and do not fight on the way. |
| Patrol (then click) | P | Then click: they walk to and fro between here and there and fight what they meet. |
| Stop | S | Ends the order of the selected units. |
| Hold position | H | The selected units stay where they are and only hit what is in reach. |
| Ability (all without a key of their own) | V | The abilities without a key of their own: one of the selected units uses its ability. Hold it for one after the other. What only changes the state of the unit, such as Overrun, all use at once. |
| Select the whole army | F2 | Selects all your units. Twice quickly: look there. |
| Select all stations | F3 | Selects all your stations. Twice quickly: look at the one on top. |
| Select the main station | F4 | Selects your main station. Twice quickly: look there. |
| Next in the selection (kind of unit, or station) | Tab | Puts the next kind of unit, or the next station, of the selection on top. |
| Previous in the selection (kind of unit, or station) | Shift + Tab | The same in the other direction. |

**Base**

| Command | Key | What it does |
| --- | --- | --- |
| Gathering place (then click) | Y | Then click: new units gather there. |
| Cancel (click or last thing ordered) | Escape | Ends a waiting click, else takes back what was ordered last and pays it back. |
| New station | B | Then click: a further station is built on that free place, if you see it. |
| Upgrade power | Z | Upgrade: more damage and healing for all your units. |
| Upgrade hull | X | Upgrade: all your units take less damage. |
| Upgrade drive | C | Upgrade: all your units walk faster. |

**Mouse (work at the mouse pointer)**

| Command | Key | What it does |
| --- | --- | --- |
| Select, confirm (hold: box) | Left click | Takes one unit, or all in a box while you hold it. Confirms a waiting order. |
| Order: walk, attack, follow; ends a waiting click | Right click | Walks, attacks or follows, by what is under the mouse. With stations or nothing selected: sets the gathering place. |
| Add to the selection, or take out | Shift + Left click | Adds to the selection, or takes out what is in it. |
| Select all of this kind | Ctrl + Left click | Selects all of this kind in the window. |
| This kind out of the selection | Ctrl + Shift + Left click | Takes all of this kind out of the selection. |
| Keep only this kind selected | D | Keeps the kind under the mouse, or the one on top, and drops the rest. |
| Take back the card or waiting unit | Delete | Cancels the last unit of the card under the mouse, or the waiting unit there. |
| Move the view (hold) | Middle click | Hold it and drag the field. |

**Camera**

| Command | Key | What it does |
| --- | --- | --- |
| Camera left | Left | Moves the view to the left. |
| Camera right | Right | Moves the view to the right. |
| Camera up | Up | Moves the view up. |
| Camera down | Down | Moves the view down. |
| Go to next station | Backspace | Looks at your next station. |
| Go to last alert | Space | Looks where you were attacked last. Again: the place before that. |
| Look at the selection | Ctrl + F | Moves the view to the selected units. |
| Follow the selection | Ctrl + Shift + F | The view stays with the selected units until you move it. |
| Zoom in | PageDown | Shows less of the field, but larger. |
| Zoom out | PageUp | Shows more of the field. |
| Zoom as at the start | Home | Back to the wide view in which a battle begins. |
| Zoom in or out | End | Changes between near and wide. |
| Life bars of all (hold) | Apostrophe | Shows the health of all units while you hold it. |
| Life bars of own units (hold) | BackSlash | Shows the health of your units while you hold it. |
| Life bars of enemies (hold) | BracketRight | Shows the health of the enemies you see while you hold it. |

**Game**

| Command | Key | What it does |
| --- | --- | --- |
| Faster battle | Num + | The battle runs faster. |
| Slower battle | Num - | The battle runs slower. |
| Pause | F9 | Stops the battle or lets it go on. Orders can be given meanwhile. |
| Menu | F10 | Opens the menu of the battle, or leads back from a menu. |
| Sound on / off | Ctrl + S | Switches all sound on or off. |
| Full screen on / off | F11 | Changes between full screen and window. |
| Effect Lab | F1 | Opens or closes the Effect Lab, outside of real battles. |
| Wiki | F12 | Opens the wiki in the game. |

**Training tools**

| Command | Key | What it does |
| --- | --- | --- |
| Open or close the tools | N | Opens or closes the panel of the training tools. Only in a training and in All units, like all tools. |
| Place the last unit again | I | Takes up the unit you placed last: click where it shall stand. |
| Place yours or enemies | J | Changes whose units you place: yours or enemies. |
| Next rank | K | The next rank for the units you place. |
| Enemies: still, defend, attack | L | Enemies that nobody leads stand still, defend themselves or attack. |
| More ore | O | Gives you more ore. |
| Remove the selected units | U | Takes the selected units off the field. |
| Remove all your units | Comma | Takes all your units off the field. |
| Remove all enemy units | Period | Takes all enemy units off the field. |

**Unit groups**

| Command | Key | What it does |
| --- | --- | --- |
| Unit group 1: Select | 1 | Selects the group. Twice quickly: look there. |
| Unit group 1: Add | Ctrl + 1 | Adds the selection to the group. |
| Unit group 1: Add, take from others | Alt + 1 | Adds the selection to the group and takes it out of all others. |
| Unit group 1: Replace | Shift + 1 | The selection becomes the group. |
| Unit group 1: Replace, take from others | Shift + Alt + 1 | The selection becomes the group and leaves all others. |
| Unit group 2: Select | 2 | Selects the group. Twice quickly: look there. |
| Unit group 2: Add | Ctrl + 2 | Adds the selection to the group. |
| Unit group 2: Add, take from others | Alt + 2 | Adds the selection to the group and takes it out of all others. |
| Unit group 2: Replace | Shift + 2 | The selection becomes the group. |
| Unit group 2: Replace, take from others | Shift + Alt + 2 | The selection becomes the group and leaves all others. |
| Unit group 3: Select | 3 | Selects the group. Twice quickly: look there. |
| Unit group 3: Add | Ctrl + 3 | Adds the selection to the group. |
| Unit group 3: Add, take from others | Alt + 3 | Adds the selection to the group and takes it out of all others. |
| Unit group 3: Replace | Shift + 3 | The selection becomes the group. |
| Unit group 3: Replace, take from others | Shift + Alt + 3 | The selection becomes the group and leaves all others. |
| Unit group 4: Select | 4 | Selects the group. Twice quickly: look there. |
| Unit group 4: Add | Ctrl + 4 | Adds the selection to the group. |
| Unit group 4: Add, take from others | Alt + 4 | Adds the selection to the group and takes it out of all others. |
| Unit group 4: Replace | Shift + 4 | The selection becomes the group. |
| Unit group 4: Replace, take from others | Shift + Alt + 4 | The selection becomes the group and leaves all others. |
| Unit group 5: Select | 5 | Selects the group. Twice quickly: look there. |
| Unit group 5: Add | Ctrl + 5 | Adds the selection to the group. |
| Unit group 5: Add, take from others | Alt + 5 | Adds the selection to the group and takes it out of all others. |
| Unit group 5: Replace | Shift + 5 | The selection becomes the group. |
| Unit group 5: Replace, take from others | Shift + Alt + 5 | The selection becomes the group and leaves all others. |
| Unit group 6: Select | 6 | Selects the group. Twice quickly: look there. |
| Unit group 6: Add | Ctrl + 6 | Adds the selection to the group. |
| Unit group 6: Add, take from others | Alt + 6 | Adds the selection to the group and takes it out of all others. |
| Unit group 6: Replace | Shift + 6 | The selection becomes the group. |
| Unit group 6: Replace, take from others | Shift + Alt + 6 | The selection becomes the group and leaves all others. |
| Unit group 7: Select | 7 | Selects the group. Twice quickly: look there. |
| Unit group 7: Add | Ctrl + 7 | Adds the selection to the group. |
| Unit group 7: Add, take from others | Alt + 7 | Adds the selection to the group and takes it out of all others. |
| Unit group 7: Replace | Shift + 7 | The selection becomes the group. |
| Unit group 7: Replace, take from others | Shift + Alt + 7 | The selection becomes the group and leaves all others. |
| Unit group 8: Select | 8 | Selects the group. Twice quickly: look there. |
| Unit group 8: Add | Ctrl + 8 | Adds the selection to the group. |
| Unit group 8: Add, take from others | Alt + 8 | Adds the selection to the group and takes it out of all others. |
| Unit group 8: Replace | Shift + 8 | The selection becomes the group. |
| Unit group 8: Replace, take from others | Shift + Alt + 8 | The selection becomes the group and leaves all others. |
| Unit group 9: Select | 9 | Selects the group. Twice quickly: look there. |
| Unit group 9: Add | Ctrl + 9 | Adds the selection to the group. |
| Unit group 9: Add, take from others | Alt + 9 | Adds the selection to the group and takes it out of all others. |
| Unit group 9: Replace | Shift + 9 | The selection becomes the group. |
| Unit group 9: Replace, take from others | Shift + Alt + 9 | The selection becomes the group and leaves all others. |
| Unit group 10: Select | 0 | Selects the group. Twice quickly: look there. |
| Unit group 10: Add | Ctrl + 0 | Adds the selection to the group. |
| Unit group 10: Add, take from others | Alt + 0 | Adds the selection to the group and takes it out of all others. |
| Unit group 10: Replace | Shift + 0 | The selection becomes the group. |
| Unit group 10: Replace, take from others | Shift + Alt + 0 | The selection becomes the group and leaves all others. |

**Saved views**

| Command | Key | What it does |
| --- | --- | --- |
| Saved view 1: Go there | F5 | Looks at the saved place. |
| Saved view 1: Save | Ctrl + F5 | Stores the present place of the view. |
| Saved view 2: Go there | F6 | Looks at the saved place. |
| Saved view 2: Save | Ctrl + F6 | Stores the present place of the view. |
| Saved view 3: Go there | F7 | Looks at the saved place. |
| Saved view 3: Save | Ctrl + F7 | Stores the present place of the view. |
| Saved view 4: Go there | F8 | Looks at the saved place. |
| Saved view 4: Save | Ctrl + F8 | Stores the present place of the view. |
| Saved view 5: Go there | Shift + F5 | Looks at the saved place. |
| Saved view 5: Save | Ctrl + Shift + F5 | Stores the present place of the view. |
| Saved view 6: Go there | Shift + F6 | Looks at the saved place. |
| Saved view 6: Save | Ctrl + Shift + F6 | Stores the present place of the view. |
| Saved view 7: Go there | Shift + F7 | Looks at the saved place. |
| Saved view 7: Save | Ctrl + Shift + F7 | Stores the present place of the view. |
| Saved view 8: Go there | Shift + F8 | Looks at the saved place. |
| Saved view 8: Save | Ctrl + Shift + F8 | Stores the present place of the view. |

### This wiki

This part is about the wiki inside the game, not about the one you are reading. The one you are reading is made from it. The wiki explains everything in the game: units, opponents, rules and keys. All numbers are read from the game itself when you open it, so they are never old. The pages are linked, a click on a marked word leads on. It opens with the button Wiki in every main menu: the title, Practice, Training, the menu of a battle, before and after a battle, and the shop. It has its own key too (F12). The search finds names, other words for them and words in the text, also the names that machines had before.

**How to use it well**

In a battle select a unit, yours or an enemy's, before you open the wiki, and you land on its page. The battle waits meanwhile.

**The map**

Every dot is a page. Point at one to see what it is connected with. A right click, or the button "Connections", gathers all its connections around it. There a click on one of them goes on to that page's connections, and a click on the middle opens the article. Escape leads back to the globe. The list on the left shows and hides kinds of pages.

**Where to begin**

If all of this is new, read [[kachinsky-modes|A run]], [[kachinsky-rules|How a battle is won]] and Orders first. Then look at the units of your company: [[kachinsky-spark|Spark]] or [[kachinsky-longview|Longview]].

## How it does it
Nobody types this page. The script `tools/wiki_export.sh` of the game makes it from the wiki in the game, which reads every number from the data and the rules themselves. After a change of the game the script runs again. Corrections belong into the game (`data/wiki.json` for texts, `data/units.json` for values), not here.

## Where it sits in the pipeline
It belongs to [[kachinsky]]. The other pages of this set: [[kachinsky-units]], [[kachinsky-spark]], [[kachinsky-anvil]], [[kachinsky-longview]], [[kachinsky-opponents]], [[kachinsky-fields]], [[kachinsky-difficulty]], [[kachinsky-modes]], [[kachinsky-rules]].

## Who receives its output
[[giovanni]], who plays the game and decides about it, and every instance of [[claude-code]] that works on it.
