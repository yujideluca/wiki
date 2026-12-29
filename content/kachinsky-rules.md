---
id: kachinsky-rules
title: Kachinsky: rules of the battle
aliases: [Kachinsky rules, how a battle is won]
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
[[kachinsky]] is a strategy game for the computer that is being developed. The rules of a battle: ore, stations, cards, how a battle is won, how damage works and what every effect does.

## What it does
### Ore

Ore is the money of a battle. You pay with it for units, upgrades and further stations. It flows by itself, you give no order for it. Your main station brings 6.6 per second, each finished further station 3.3 more. 50 % of that comes from the robots of the station, as long as they live. Both sides begin with 180. A further station on a [[kachinsky-fields|rich site]] earns double.

**How to use it well**

Ore that lies around does nothing. Spend it all the time, and build a further station when no attack is close: it has earned its price back 54.55 seconds after it is finished. In a run the opponent often has another income than you, see [[kachinsky-modes|the table of the days]].

**What is lost**

When a building site or a station is destroyed, the ore in it and in its queue is gone. What you cancel yourself is paid back: units and upgrades in full, a building site in part.

### Stations

Stations are your buildings. You begin with one [[kachinsky-units|main station]] and can add up to 3 [[kachinsky-units|further stations]]. They bring ore, build the units on their cards, work on upgrades and shoot at enemies who come close. A side without any station has lost.

**How to build one**

Send a unit to a free place first: you can only build where you see the ground at this moment. Then use the command New station (B) and click on the place with the left button, on the field or on the minimap. Rings show the free places: a bright one is in sight, a red one is not. The game never chooses a place for you. A station costs 180 ore, and it is refused while enemy ground units stand close. The unit may leave as soon as the building site stands. Your opponents have to look first too, so a unit of theirs at a free place tells you what comes next.

**How to use it well**

A second station pays for itself after a while, opens more cards and counts at the decision. But while you pay for it your army is smaller, so build it after a won fight or while the enemy is far away.

**Good to know**

Stations are neither light nor heavy: extra damage against heavy machines does not count against them. Units shoot at other units first and at stations only after them. Healers cannot mend a station.

**Rich sites**

Some fields have [[kachinsky-fields|rich sites]], marked with a ring. A station there earns double, but the place is always more exposed than the safe one behind your main station.

### Robots

Every finished station has 20 small robots. They dig ore in four glowing blocks beside it, on the side away from the enemy, or as near to that side as walls and drops allow. The robots of a station bring 50 % of its ore, each the same part. Each has 24 health. A destroyed robot is back after 10 seconds, free of charge, however many are gone. When the station falls, its robots go with it. A building site has none yet: they come at the moment it is finished.

**How to use it well**

Go around the station of an enemy and strike its robots from behind: long guns with splash take several with one shot. A right click on a robot attacks it. On an attack-move your units shoot the station as soon as they see it, so give the order for robots yourself. To stop the ore for good you must destroy the station.

**Your own robots**

They need no orders and cannot fight. Keep a few units near your blocks when small fast groups are about. Select a station to see how many of its robots live.

**Good to know**

Robots are light machines on the ground: what is good against light units is good against them. They do not count as units: they take no place in your army, healers do not mend them, and units walk through them. Enemies shoot at your units first, then at what is nearer, the station or its robots. On an attack-move they go for the station as soon as they see it. In the fog you do not see the robots of the enemy.

### Building site

A further [[kachinsky-units|station]] is a building site for 30 seconds before it is finished. It begins with 30 % of its health and grows until it is done. Until then it has no robots, brings no ore, builds nothing and does not shoot. All of that starts at one moment, when it is finished.

**How to use it well**

Keep some units beside it: it cannot help itself. Strike the sites of the enemy, because they have paid the whole price and have nothing from it yet.

**Giving it up**

Select the site and use Cancel (Escape): you get 135 of the 180 ore back. Do it when the site cannot be saved. Your last station cannot be given up this way.

**In the count**

A building site keeps a side alive, but at the decision only finished stations count.

### Card rack

The rack of a station is the set of unit cards it can build. One finished station opens the first 3 cards of your deck, each further one the next 2. Only the number counts, not which stations they are, and every finished station builds every open card.

**Losing a station**

When a station falls, the last open cards of your deck are locked. A new station anywhere opens them again. With two stations left the cards for two stations stay open, even when the main station is gone.

**How to use it well**

The order of your deck decides what you can build early, and you change it in the [[kachinsky-modes|shop]]. Put a cheap fighter and something that hits flyers among the first 3. Two stations build twice as fast, each has its own queue.

**The first day**

In the battles of the first [[kachinsky-modes|day]] one station is enough for every card, and you need not think about racks. The same holds in [[kachinsky-modes|Training]] without an opponent, [[kachinsky-modes|All units]], [[kachinsky-modes|Stutter-step]] and [[kachinsky-modes|Skirmish]].

### Cards and squads

Each unit you can build is a card. The cards you bring into a battle are your deck. You press the key of a card and pay its ore. A station then builds the whole squad, which can be one large machine or several small ones. The time depends only on the price: 6 ore of it are built per second.

**How to use it well**

The keys follow the order of the deck: the first card is on (Q), the second on (W). Hold the key to order more of the same, see [[kachinsky-controls|rapid fire]]. A mixed deck is safer than one with a single idea: bring a front line, something behind it, and an answer to flyers.

**One figure**

Health and damage are given for one figure of a squad. The pages also give the sum for the squad where that helps.

### Queue

Each station builds one squad after the other. What waits is its queue. A new order goes to the station with the card that is free soonest. You pay when you order, not when the unit appears. An upgrade runs beside the queue and does not slow it down.

**Taking it back**

Cancel (Escape) takes back what you ordered last and pays all of it back. A click on a waiting unit in the list of stations cancels that one.

**How to use it well**

Keep queues short. Ore in a long queue is ore you cannot use for something better, and it is lost when the station falls. If your ore still grows while every station is busy, build a further station.

**A certain station**

Select your stations (F3) and go from one to the next (Tab). The one on top takes your cards alone.

### Figure limit

A side can never have more than 40 figures. Every machine counts as one figure, small or large, and those still in a queue count too. Stations and the [[kachinsky-opponents|boss machine]] that an opponent sends by itself do not count; a boss machine placed with the training tools does. A card that would go over the limit is refused. With the [[kachinsky-modes|training tools]] you can place up to 120 for each side. An opponent of a training still builds only up to 40.

**How to use it well**

Swarms fill the limit fast, big machines hardly at all. When you come near it, order expensive units, spend on upgrades, and attack: an army at the limit does not grow by waiting.

### Upgrades

Upgrades make all your units stronger, those on the field and those still to come. They are Power, Hull and Drive. Each level of Power gives 20 % more damage and healing. Each level of Hull makes units as tough as with 20 % more health. Each level of Drive makes them 8 % faster.

**Price and time**

Each has 2 levels. The first costs 75 ore and takes 20 seconds, the last costs 125 ore and takes 30 seconds. A station works on one upgrade at a time, so several stations can work on several.

**How to use it well**

An upgrade is worth more the larger your army is. Build units first and upgrade when there is a pause. Power (Z) helps guns and large armies, Hull (X) helps those in front, Drive (C) helps you to catch or to escape.

**What stays the same**

Stations get nothing from upgrades. The fixed numbers in special effects, such as a shield or a burst, do not grow either.

### How a battle is won

You win when the enemy has no station left. Building sites count as stations here. The fall of the main station alone ends nothing: a side fights on with the others. If both sides still stand 3 minutes after the target time, the decision ends the battle. A side can also give up. [[kachinsky-modes|Stutter-step]] and [[kachinsky-modes|Skirmish]] end when a side has no unit left. [[kachinsky-modes|All units]] and [[kachinsky-modes|Training]] without an opponent have no end.

**The early shield**

For the first 2 minutes a main station takes only half of all damage. So a very early rush at it is hard, while further stations have no such shield.

**How to use it well**

First win a fight in the open, then go for the stations. Take the small ones first when they are on your way: each costs the enemy income and cards. After the main station falls, hunt the rest at once.

### The decision

Each battle has a target time. 3 minutes after it the battle is decided, whoever is ahead. The side with more finished stations wins, the main station counted as one. If both have as many, the larger army wins: the price of all living units, less what they have lost in health. From the target time on, the clock shows the countdown and the stations of both sides. The small modes and [[kachinsky-modes|Training]] without an opponent have no target time.

**How to use it well**

Look at the clock when the target time comes. If you are behind, build a station while it can still be finished or destroy one of theirs. If you are ahead, defend: you need not win another fight.

**Fast victory**

Winning before the target time brings extra [[kachinsky-modes|coins]].

### Giving up

Both sides can end a battle early by giving up. The other side has then won. The opponent does it when it reckons that it can no longer win: its army is beaten and yours stands at its stations. It never does so before the battle is 1 minute old. It judges only by what it can see.

**When you give up**

In a run the menu of a battle (F10) has "Give up this battle". It counts as a defeat, so it uses your [[kachinsky-modes|retry]] or ends the run. "Give up this run" ends the whole run and counts as nothing.

**How to use it well**

Give up when nothing can be saved and use the time for the second try. To make the opponent give up, stay at its stations and beat new units as they appear.

### Damage and beat

A unit fights in a beat: it stands still for a moment, hits, and then has to reload. The hit takes its damage from the health of the target at once. Some units do more or less damage to heavy machines or to flyers. If a unit is moved while it stands and takes aim, the hit is lost. Who fights at close range needs longer after a run: from the halt to the hit it takes 15 % more than the whole beat, for the first hit and after every other run. Steps of less than 0.3 m do not count as a run.

**Damage per second**

This is the damage of one hit divided by the time of the whole beat. The pages also show it for one ore, so that cheap and expensive units can be compared.

**Whom it hits**

Without an order a unit takes the nearest enemy it can hit. Units come first, stations after them. It does not set off after an enemy that it only sees across a [[kachinsky-fields|wall]] or a [[kachinsky-fields|chasm]], out of its reach and a long walk away. If the target runs too far away before the hit, the hit misses.

**How to use it well**

Many small hits waste little on weak targets, one large hit wastes much. So set big slow guns against big machines, and fast or splash weapons against swarms. Walking while a unit reloads costs nothing: see stutter-step.

### Stutter-step

Stutter-step means: shoot, walk while the gun reloads, shoot again. The gun loses no time by it. A unit has to stand only for the short moment before its hit. In the last 0.1 seconds of that moment an order to walk lets the shot go at once. After the shot the unit may walk until it has reloaded.

**How to do it**

Give the order to walk right after the shot, then attack-move (A) before the gun is ready. Do it backwards from fighters who must come close: they cannot hit who keeps walking away, since they wait after every run. Do it forwards after those who flee.

**What counts as clean**

The game rewards clean steps with [[kachinsky-modes|coins]] when you win. The order to walk has to come within the first 60 % of the reload, the unit has to get 0.5 m away, and the next shot has to begin within 0.35 seconds of being ready. Units at close range do not count. A ring and a sound show each clean step.

**How to use it well**

It pays most with fast guns against slow or short-armed enemies. Train it in the small mode [[kachinsky-modes|Stutter-step]]. It does not pay against guns that reach further than yours: there you should close in.

### Reach

Reach is the distance from which a unit can hit, measured from edge to edge. Units with a short reach have to run up to their target, take hits on the way and need a moment after the halt before they hit. Guns with a long reach begin the fight. A unit that attacks on its own also looks a little further than it reaches and walks up to what it finds.

**How to use it well**

Put short reach in front and long reach behind it. Against long guns do not stand still: run in, most of them fire slowly. A unit at a station has its gun beside it, which reaches 7 m.

**Walls and chasms**

Walls and [[kachinsky-fields|chasms]] stop walking, but not shots. A long gun behind a [[kachinsky-fields|wall]] or across a drop is hard to catch.

### Light

Every unit is either light or heavy. Light machines are the small or thin ones. They take the normal damage of every weapon. Extra damage against heavy machines does not touch them, and some splash weapons are made for them.

**How to use it well**

Light units are the answer to guns made against heavy machines: those shoot slowly and waste most of each hit. Keep light swarms away from splash, spread them out or let something tough go first.

### Heavy

Every unit is either light or heavy. Heavy machines are the thick ones that take a lot. Some weapons do extra damage to heavy machines, and a few do less to them. The weight changes nothing else: how much a machine takes is its health.

**How to use it well**

Heavy machines belong in front. Before you build them, look whether the enemy has weapons against heavy: then mix in light units. Against heavy enemies such weapons are worth more than anything else for their price. Flying machines can be heavy too.

### Flying units

Flyers move above the field. Only units that can hit the air can touch them. They cross [[kachinsky-fields|walls]], [[kachinsky-fields|chasms]], the void beside the floor and stations and take the straight way. Many ground units cannot hit them at all, and some guns do far more damage to flyers than to others.

**Defence**

A few guns that hit air are enough if they stand where the flyers come. All stations hit flyers too. The column "Can hit" says it for each unit: [[kachinsky-units|all units compared]].

**How to use it well**

Fly around the guns and strike where nobody can answer: siege guns that hit only the ground, healers, building sites. A finished station shoots back. Go away when guns against flyers arrive. A flyer that meets many such guns is lost money.

### Splash

A weapon with splash also hurts the enemies around its target. Everyone within the given distance of the target takes the hit in full, not only a part. It only reaches enemies on the same level: a hit on the ground does not hurt flyers. Your own units are never hurt.

**How to use it well**

Use it against swarms and against units that stand close together. Against one single machine it is an ordinary weapon. If the enemy has splash, attack from several sides or with a few large machines, so that each hit finds only one.

### Healing

Healing gives hurt units their health back, never more than they had. Some machines heal others, some effects heal the unit itself. A healer without another task walks to the hurt ally who needs it most, up to 10 m away, and heals one at a time until another needs it more. Several healers share the hurt ones. Stations cannot be healed.

**How to use it well**

Healing is worth most on large machines that live long: a small one is dead before it helps. Keep healers behind the front. On an attack-move they stay behind the army by themselves; sent alone, they [[kachinsky-controls|stop at your own units]] on the way. A right click on a hurt unit sends a healer to it.

**Against healers**

Shoot the healer first, or strike so hard that nobody is hurt for long, only destroyed.

**What makes it stronger**

The rank of the healer, the Power upgrade and units that strengthen it.

### Set up, dig in, blow up

Three kinds of machines follow a rule of their own: one has to be set up, one digs in for good, one blows itself up. All do it by themselves, and at once when you press their key. [[kachinsky-longview|Tripod]] has to be set up after every walk before it shoots; it begins when it stops. Its key (V) fixes it in place: then it stays there whatever you order, until you press again. [[kachinsky-anvil|Stakegun]] and [[kachinsky-anvil|Pillbox]] are built like every card, walk to their place at most 10 m from a station of yours and dig in there: when they stop, or as soon as an enemy is in reach. Their key (V) makes them do it at once where they stand, if a station is near enough. Then they never move again, and nothing pushes them away. [[kachinsky-spark|Keg]] is gone with its first hit, which hurts all around the target. Its key (V) blows it up where it is.

**How to choose the place**

The [[kachinsky-controls|gathering place]] of the station decides where a gun digs in. Until it stands, you can send it to another place near a station. An order further away brings it only to the nearest place that is allowed.

**How to use it well**

Walk around a gun that has dug in, or attack another station: it cannot follow. Attack one that is being set up at once. Keep your units apart when a runner that blows itself up comes near, and shoot it first.

### Abilities

Some units have an ability: something strong that they do only when you say so. Select the units and press the key of the ability. That is Ability (V) for all, until you give one [[kachinsky-controls|a key of its own]]. What changes the state of the unit itself, such as the Overrun of [[kachinsky-spark|Nail]] or the Full Steam of [[kachinsky-spark|Piston]], is used by all selected units that are ready, at one press. Of jumps, shots at a target, going home and blowing up each press uses only one, so a group does not waste all at once. Then the unit has to wait before it can do it again. Every ability in the selection has a button. It fills up from below meanwhile: full and bright means ready. With several units it shows the one that is ready next, and the number says how many are ready now. What a unit does by itself has no button; the tooltip of its card says so.

**Kinds of abilities**

Some need an enemy, some go towards the mouse, some need nothing, and some bring the unit home. Over an enemy, those that need one come first. Of those without a target, the most damaged unit goes first. A switch, such as the one of [[kachinsky-longview|Tripod]], turns all selected units at once.

**Coming home**

On a key it shares, going home comes last: when other units with abilities on that key are selected too, nobody goes home. Bring their layer to the top (Tab), click the button, or give it a key of its own.

**How to use it well**

Hold the key and move the mouse over the targets: one unit after the other acts, see [[kachinsky-controls|rapid fire]]. With Shift the ability comes after the orders before it. Stunned units cannot use theirs, and stations cannot be its target.

### Fixed in place

A fixed unit stays where it is. No order and no push moves it. It still turns and shoots at what comes into reach, and you can choose its target. One press fixes all selected units that can be. A mortar is let go by the next press; if some are fixed and some not, the press fixes the rest first. A gun that digs in stays for good. Four pegs on the ground mark a fixed unit.

**How to use it well**

Fix [[kachinsky-longview|Tripod]] in a good place, and you can send the whole army away with one order while it stays and covers the way back. With Shift it is fixed at the end of its way. Remember to let it go before you move on.

### Blowing itself up

The unit destroys itself, and its blast hurts all enemies around it. The blast is as strong as its hit, with [[kachinsky-modes|rank]] and upgrade, and reaches just as far. It hurts only enemies on the same level. Each press blows up one unit, the most damaged first. Holding the key does not go on, and on a shared key it comes after the abilities that cost nothing.

**How to use it well**

Press when many small enemies stand around it, or when it would be shot before it arrives. Otherwise let it run: it goes off by itself at its target.

### Damage from effects

Some effects deal damage of their own, beside the normal weapon. It is a fixed amount. [[kachinsky-modes|Ranks]] and the Power upgrade do not raise it, and it makes no difference whether the target is heavy. A shield and the Hull upgrade of the target weaken it as they weaken every hit.

**How to use it well**

Use the large single hit on something expensive, not on one figure of a swarm. A burst at the moment of death is best in the middle of many small enemies.

### Slowing

A slowed unit walks slower for a moment. It fights as fast as before. The effect lasts for the time given and begins anew with each hit. Slows do not add up: the strongest one counts, for the longest time.

**How to use it well**

Slow those who have to come close: every step more is time for your guns. It also catches those who run away. Spread the hits over several enemies, because a second hit on the same one adds little. Slowing long guns or stations brings nothing.

### Speeding up

A unit that is sped up walks faster for a moment. Its weapon does not fire faster. It does not add up: the strongest one counts, for the longest time. A slow and a speed-up on the same unit work against each other.

**How to use it well**

Speed decides whether you catch somebody and whether you get away. Use it to cross the ground in front of long guns, to surround, or to leave a lost fight. In a fight where everybody already stands, it is wasted.

### Strengthening

A strengthened unit does more damage for a moment. It counts for each normal hit in that time and also for healing. It does not add up with another one of its kind: the strongest counts. It comes on top of [[kachinsky-modes|ranks]] and upgrades.

**How to use it well**

It is worth as much as the units it reaches. Keep the helper in the middle of your best guns, and never build it before you have an army. A second helper in the same place adds nothing.

### Shields

A shield takes damage in place of the unit, up to a fixed amount and only for a while. What is left of it disappears when its time is over. Two shields do not add up: the larger one counts. It works against every kind of damage.

**How to use it well**

Shields are strong against many small hits and in the first moment of a fight. Against somebody who shields himself in a beat, wait for the end of it or hit so hard that the shield is only a small part. Shields for others work only when these stand close.

### Stunning

A stunned unit can neither walk, fight nor use its ability for a moment. A hit it was about to do is lost. A second stun does not add its time: the one that ends later counts. Stations cannot be stunned.

**How to use it well**

Stun what is dangerous and slow: a big gun loses a large hit by it. Stun the front of an attack in a narrow way and those behind stand in line. Or stun somebody who flees, so that yours catch up.

### Pushing

A push moves an enemy a short way back, straight away from the one who pushes. An ordinary attack moves nobody, however many attack; only units whose text says so push. A push never puts a unit into a wall, off the floor or across a [[kachinsky-fields|chasm]], and stations cannot be pushed.

**How to use it well**

It keeps those with a short reach from hitting, because they have to walk up again. It does nothing useful against guns: for them more distance is no harm. Pushed enemies may also leave the reach of your own front.

### Faster reloading

A unit that reloads faster fights in a shorter beat for a moment. The time it stands still before the hit stays as it is, only the wait after it gets shorter. It also makes healing faster. It does not add up, the strongest one counts.

**How to use it well**

Start it when the unit has a target in reach, not on the way there. It helps most in a fight that is decided in a few seconds.

### Jumps

Some units can be at another place in one moment: a short jump towards the mouse, or back home to a station. A short jump may lead over a [[kachinsky-fields|wall]], over a [[kachinsky-fields|chasm]] or past enemies, never into a wall, off the floor or into a station. After it the unit goes on with its order. A jump home ends all its orders, and enemies stop chasing it.

**How to use it well**

Jump out of a splash or away from fighters, and jump at long guns. A unit that goes home before it falls costs nothing to replace, so watch the health of those who can. The way back to the front is long: do not send everybody at once.

**Where home is**

The main station, after its fall the nearest station you still have.

### Telling machines apart

The shape of a machine tells whose company it is and what it does, without reading its name. [[kachinsky-spark|Spark]] machines are lean living giants of electricity with long thin limbs, narrow waists and blades of light. [[kachinsky-anvil|Anvil]] machines are broad, upright mass-produced war machines with square shoulders and plug-in weapons. [[kachinsky-longview|Longview]] machines are duel robots clipped together on a thin frame, with big helmets, heavy forearms and a clean ring or arc of light. The bosses are huge machines of the same companies.

**What it does**

A close fighter carries a solid tool and no barrel. A gun has an open mouth, and one that hits flyers points clearly upwards. A healer of ground units holds two arms open with pads. A machine with a command of its own carries the same small sign, and one that can go home a hoop, on Anvil a small square frame low on its back.

**In a fight**

Each machine has a rim in the colour of its side and a large patch of it on top. In a crowd machines are drawn a little smaller, with shorter health bars, so that they can still be counted. A hit tints a machine for a moment.

## How it does it
Nobody types this page. The script `tools/wiki_export.sh` of the game makes it from the wiki in the game, which reads every number from the data and the rules themselves. After a change of the game the script runs again. Corrections belong into the game (`data/wiki.json` for texts, `data/units.json` for values), not here.

## Where it sits in the pipeline
It belongs to [[kachinsky]]. The other pages of this set: [[kachinsky-units]], [[kachinsky-spark]], [[kachinsky-anvil]], [[kachinsky-longview]], [[kachinsky-opponents]], [[kachinsky-fields]], [[kachinsky-difficulty]], [[kachinsky-modes]], [[kachinsky-controls]].

## Who receives its output
[[giovanni]], who plays the game and decides about it, and every instance of [[claude-code]] that works on it.
