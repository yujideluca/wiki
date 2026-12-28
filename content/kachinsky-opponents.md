---
id: kachinsky-opponents
title: Kachinsky: opponents
aliases: [Kachinsky bosses, computer opponents, Rust Patrol, Kite Club, Scrap Hive, Ember Runners, Toll Crew, Gate Wardens, Iron Haulers, Survey Team, Relay Office, The Stampede, The Builder, The Marksman, The Phalanx, Restless Crew, Greed Hunters, Titan Builders, First Minute Mob, Mending Crowd, Sky Thieves, Decoy Crew, The Big Bang, Counter Guard, Doorstep Gang, Thunder Fleet, Rolling Fortress, Final Hour, Creeping Guns, Three Fronts, Hidden Blade, The Campers, Tightening Net]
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
[[kachinsky]] is a strategy game for the computer that is being developed. All opponents that the computer plays: the small ones and the bosses of a run, and those with a plan of their own that are met in practice. The game keeps the plans of the last kind secret, so they are not told here either.

## What it does
### When they act

The opponents of a run on the level Normal; the other [[kachinsky-difficulty|levels]] change these numbers. "Turns back below" is the strength of their army compared with the enemy in front of it: the lower the number, the bolder they are. Income and strength are parts of yours.

| Opponent | Battle | Style | First attack after | Then every | Turns back below | Builds stations at | Buys upgrades at | Income | Strength |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Ember Runners | day 1 | Fast raiders | 55 s | 30 s | 55 % | none by plan | none by plan | 55 % | 90 % |
| Gate Wardens | day 1 | Turtle | 180 s | 70 s | 90 % | 90 s | none by plan | 55 % | 90 % |
| Iron Haulers | day 1 | Heavy machines | 75 s | 40 s | 70 % | 100 s | none by plan | 66 % | 99 % |
| Kite Club | day 1 | Air raids | 100 s | 45 s | 60 % | none by plan | none by plan | 55 % | 90 % |
| Relay Office | day 1 | Repair teams | 75 s | 35 s | 65 % | 70 s | none by plan | 66 % | 99 % |
| Rust Patrol | day 1 | Early raids | 60 s | 45 s | 60 % | none by plan | none by plan | 55 % | 90 % |
| Scrap Hive | day 1 | Swarm | 70 s | 40 s | 65 % | none by plan | none by plan | 55 % | 90 % |
| Survey Team | day 1 | Long range | 100 s | 50 s | 80 % | 80 s | none by plan | 66 % | 99 % |
| Toll Crew | day 1 | Economy | 120 s | 60 s | 75 % | 35 s | none by plan | 55 % | 90 % |
| Ember Runners | day 2 | Fast raiders | 55 s | 30 s | 55 % | none by plan | none by plan | 82 % | 95 % |
| Gate Wardens | day 2 | Turtle | 180 s | 70 s | 90 % | 90 s, 170 s | 120 s | 82 % | 95 % |
| Iron Haulers | day 2 | Heavy machines | 110 s | 65 s | 70 % | 100 s | 150 s | 98 % | 105 % |
| Kite Club | day 2 | Air raids | 100 s | 45 s | 60 % | none by plan | none by plan | 82 % | 95 % |
| Relay Office | day 2 | Repair teams | 75 s | 35 s | 65 % | 70 s, 160 s | 140 s | 98 % | 105 % |
| Rust Patrol | day 2 | Early raids | 60 s | 45 s | 60 % | none by plan | none by plan | 82 % | 95 % |
| Scrap Hive | day 2 | Swarm | 70 s | 40 s | 65 % | none by plan | none by plan | 82 % | 95 % |
| Survey Team | day 2 | Long range | 100 s | 50 s | 80 % | 80 s | 180 s | 82 % | 95 % |
| Toll Crew | day 2 | Economy | 120 s | 60 s | 75 % | 35 s | 160 s | 82 % | 95 % |
| The Stampede | day 1, boss | Boss of speed | 50 s | 40 s | 50 % | none by plan | 150 s | 73 % | 95 % |
| The Builder | day 1, boss | Boss of stations | 240 s | 60 s | 75 % | 15 s | 170 s | 73 % | 95 % |
| The Phalanx | day 1, boss | Boss of heavy blocks | 130 s | 70 s | 65 % | 60 s | 100 s | 73 % | 95 % |
| The Marksman | day 1, boss | Boss of long guns | 130 s | 60 s | 80 % | 45 s | 140 s | 73 % | 95 % |
| The Stampede | day 2, boss | Boss of speed | 50 s | 40 s | 50 % | 60 s, 150 s | 150 s, 230 s, 300 s | 102 % | 88 % |
| The Builder | day 2, boss | Boss of stations | 240 s | 60 s | 75 % | 15 s, 45 s, 80 s | 170 s, 230 s, 300 s | 85 % | 80 % |
| The Phalanx | day 2, boss | Boss of heavy blocks | 130 s | 70 s | 65 % | 60 s, 140 s | 100 s, 180 s, 260 s | 85 % | 80 % |
| The Marksman | day 2, boss | Boss of long guns | 130 s | 60 s | 80 % | 45 s, 100 s | 140 s, 220 s, 300 s | 85 % | 80 % |

### How opponents think

The computer plays by your rules: it pays the same prices, has the same limits and sees only what its side sees. It gathers an army, leaves when that is large enough, goes home when a fight looks lost, and answers what it has seen of you with fitting cards. Each opponent has its own style, see its part below.

**Who comes**

Each [[kachinsky-modes|run]] draws its opponents anew. Nobody comes twice in a run, all companies appear, and a new run does not begin with the same one as the last.

**Not a clock**

The time of the first attack and between attacks differs by up to 20 % from battle to battle, and an attack may take any way across the field.

**How to use it well**

The best moment to strike is right after you have beaten an attack: their army is gone and yours is there. Read the [[kachinsky-modes|briefing]]: it says in one line how they fight, and the list of opponents says what to do.

### The boss machine

The last battle of each [[kachinsky-modes|day]] is against a boss. At some point it sends one huge machine of its own: the [[kachinsky-units|Stampede]], the [[kachinsky-units|Builder]], the [[kachinsky-units|Marksman]] or the [[kachinsky-units|Phalanx]]. No boss comes twice in a run. Only opponents bring such machines: the [[kachinsky-modes|shop]] and the decks never offer you one. It comes at half of the target time, or earlier when you have destroyed 30 % of the money its side gets until the target time. It is announced 20 seconds before. In the battle it bears the name of your opponent.

**What it does**

Its strength is not only its gun: one makes the army around it faster, one speeds up the work of its stations, one shoots from far away and one shields its army. It does not walk out alone at once. It waits up to 40 seconds for an army to go with.

**How to use it well**

Use the warning to gather everything near a station of yours, whose gun helps. The boss machine is [[kachinsky-rules|heavy]] and on the ground, so units that hurt heavy machines do most. Killing it does not win the battle, the stations have to fall as well.

### Rust Patrol

Rust Patrol is a small opponent of [[kachinsky-spark|Spark]]. Its style: Early raids. They come early in small groups, so fight near your station.

| Value | Rust Patrol |
| --- | --- |
| Company | [[kachinsky-spark|Spark]] |
| Kind | Early raids |
| Met as | first battle of a day |

**What to do**

Keep units beside the main station: its guns help you.

**The cards it may bring**

[[kachinsky-spark|Burr]], [[kachinsky-spark|Dash]], [[kachinsky-spark|Nail]], [[kachinsky-spark|Chisel]], [[kachinsky-spark|Fuse]], [[kachinsky-spark|Tack]], [[kachinsky-spark|Cinder]], [[kachinsky-spark|Flit]]. Each run draws some of them, no rare ones on the first day.

**Units that do well against these cards**

[[kachinsky-longview|Gantry]], [[kachinsky-anvil|Stamper]], [[kachinsky-anvil|Flail]], [[kachinsky-anvil|Rake]], [[kachinsky-longview|Press]], [[kachinsky-spark|Shears]]. The best average lead in the [[kachinsky-units|duels]] against all these cards comes first. A duel in which only one side can hit the other counts as even here. Not in the shop of a new game (see [[kachinsky-modes|what opens when]]): [[kachinsky-longview|Gantry]], [[kachinsky-anvil|Stamper]], [[kachinsky-anvil|Flail]], [[kachinsky-anvil|Rake]], [[kachinsky-longview|Press]], [[kachinsky-spark|Shears]].

### Kite Club

Kite Club is a small opponent of [[kachinsky-spark|Spark]]. Its style: Air raids. They bring flyers, so take units that hit the air.

| Value | Kite Club |
| --- | --- |
| Company | [[kachinsky-spark|Spark]] |
| Kind | Air raids |
| Met as | first battle of a day |

**What to do**

Keep your guns against flyers together, near your station.

**The cards it may bring**

[[kachinsky-spark|Flit]], [[kachinsky-spark|Vane]], [[kachinsky-spark|Sickle]], [[kachinsky-spark|Kettle]], [[kachinsky-spark|Bellows]], [[kachinsky-spark|Lancet]]. Each run draws some of them, no rare ones on the first day.

**Units that do well against these cards**

[[kachinsky-anvil|Derrick]], [[kachinsky-anvil|Thistle]], [[kachinsky-longview|Coil]], [[kachinsky-anvil|Anchor]], [[kachinsky-longview|Gantry]], [[kachinsky-spark|Tack]]. The best average lead in the [[kachinsky-units|duels]] against all these cards comes first. A duel in which only one side can hit the other counts as even here. Not in the shop of a new game (see [[kachinsky-modes|what opens when]]): [[kachinsky-anvil|Derrick]], [[kachinsky-longview|Coil]], [[kachinsky-anvil|Anchor]], [[kachinsky-longview|Gantry]].

### Scrap Hive

Scrap Hive is a small opponent of [[kachinsky-spark|Spark]]. Its style: Swarm. Many small machines come at once.

| Value | Scrap Hive |
| --- | --- |
| Company | [[kachinsky-spark|Spark]] |
| Kind | Swarm |
| Met as | first battle of a day |

**What to do**

Tough units in front and splash damage beat a swarm.

**The cards it may bring**

[[kachinsky-spark|Burr]], [[kachinsky-spark|Fuse]], [[kachinsky-spark|Chisel]], [[kachinsky-spark|Clamp]], [[kachinsky-spark|Shears]], [[kachinsky-spark|Grinder]], [[kachinsky-spark|Flit]], [[kachinsky-spark|Squib]]. Each run draws some of them, no rare ones on the first day.

**Units that do well against these cards**

[[kachinsky-longview|Gantry]], [[kachinsky-anvil|Stamper]], [[kachinsky-longview|Press]], [[kachinsky-anvil|Flail]], [[kachinsky-longview|Sieve]], [[kachinsky-anvil|Rake]]. The best average lead in the [[kachinsky-units|duels]] against all these cards comes first. A duel in which only one side can hit the other counts as even here. Not in the shop of a new game (see [[kachinsky-modes|what opens when]]): [[kachinsky-longview|Gantry]], [[kachinsky-anvil|Stamper]], [[kachinsky-longview|Press]], [[kachinsky-anvil|Flail]], [[kachinsky-longview|Sieve]], [[kachinsky-anvil|Rake]].

### Ember Runners

Ember Runners is a small opponent of [[kachinsky-spark|Spark]]. Its style: Fast raiders. Fast machines come often, from any pass.

| Value | Ember Runners |
| --- | --- |
| Company | [[kachinsky-spark|Spark]] |
| Kind | Fast raiders |
| Met as | first battle of a day |

**What to do**

Leave a few units at home, then push out.

**The cards it may bring**

[[kachinsky-spark|Chisel]], [[kachinsky-spark|Dash]], [[kachinsky-spark|Tack]], [[kachinsky-spark|Shears]], [[kachinsky-spark|Bellows]], [[kachinsky-spark|Flit]], [[kachinsky-spark|Vane]], [[kachinsky-spark|Tether]], [[kachinsky-spark|Vault]]. Each run draws some of them, no rare ones on the first day.

**Units that do well against these cards**

[[kachinsky-longview|Gantry]], [[kachinsky-anvil|Anchor]], [[kachinsky-longview|Pelter]], [[kachinsky-anvil|Stamper]], [[kachinsky-spark|Tack]], [[kachinsky-longview|Coil]]. The best average lead in the [[kachinsky-units|duels]] against all these cards comes first. A duel in which only one side can hit the other counts as even here. Not in the shop of a new game (see [[kachinsky-modes|what opens when]]): [[kachinsky-longview|Gantry]], [[kachinsky-anvil|Anchor]], [[kachinsky-anvil|Stamper]], [[kachinsky-longview|Coil]].

### Toll Crew

Toll Crew is a small opponent of [[kachinsky-anvil|Anvil]]. Its style: Economy. They buy a second station early, so their army is late.

| Value | Toll Crew |
| --- | --- |
| Company | [[kachinsky-anvil|Anvil]] |
| Kind | Economy |
| Met as | first battle of a day |

**What to do**

Attack the new station before their army is ready.

**The cards it may bring**

[[kachinsky-anvil|Slab]], [[kachinsky-anvil|Mallet]], [[kachinsky-anvil|Bolt]], [[kachinsky-anvil|Rake]], [[kachinsky-anvil|Brick]], [[kachinsky-anvil|Thistle]], [[kachinsky-anvil|Sledge]], [[kachinsky-anvil|Bumper]], [[kachinsky-anvil|Flail]], [[kachinsky-anvil|Derrick]], [[kachinsky-anvil|Trivet]], [[kachinsky-anvil|Stamper]]. Each run draws some of them, no rare ones on the first day.

**Units that do well against these cards**

[[kachinsky-anvil|Anchor]], [[kachinsky-longview|Awl]], [[kachinsky-spark|Tack]], [[kachinsky-anvil|Mallet]], [[kachinsky-longview|Gantry]], [[kachinsky-longview|Auger]]. The best average lead in the [[kachinsky-units|duels]] against all these cards comes first. A duel in which only one side can hit the other counts as even here. Not in the shop of a new game (see [[kachinsky-modes|what opens when]]): [[kachinsky-anvil|Anchor]], [[kachinsky-longview|Gantry]].

### Gate Wardens

Gate Wardens is a small opponent of [[kachinsky-anvil|Anvil]]. Its style: Turtle. They wait at home and attack late.

| Value | Gate Wardens |
| --- | --- |
| Company | [[kachinsky-anvil|Anvil]] |
| Kind | Turtle |
| Met as | first battle of a day |

**What to do**

Take more stations while they wait, then outnumber them.

**The cards it may bring**

[[kachinsky-anvil|Thistle]], [[kachinsky-anvil|Rake]], [[kachinsky-anvil|Bolt]], [[kachinsky-anvil|Girder]], [[kachinsky-anvil|Derrick]], [[kachinsky-anvil|Slab]], [[kachinsky-anvil|Brick]], [[kachinsky-anvil|Canopy]], [[kachinsky-anvil|Caisson]], [[kachinsky-anvil|Trivet]], [[kachinsky-anvil|Rampart]]. Each run draws some of them, no rare ones on the first day.

**Units that do well against these cards**

[[kachinsky-anvil|Mallet]], [[kachinsky-anvil|Anchor]], [[kachinsky-spark|Burr]], [[kachinsky-anvil|Slab]], [[kachinsky-anvil|Canopy]], [[kachinsky-anvil|Pick]]. The best average lead in the [[kachinsky-units|duels]] against all these cards comes first. A duel in which only one side can hit the other counts as even here. Not in the shop of a new game (see [[kachinsky-modes|what opens when]]): [[kachinsky-anvil|Anchor]], [[kachinsky-anvil|Canopy]], [[kachinsky-anvil|Pick]].

### Iron Haulers

Iron Haulers is a small opponent of [[kachinsky-anvil|Anvil]]. Its style: Heavy machines. Their machines are heavy and tough, and arrive together.

| Value | Iron Haulers |
| --- | --- |
| Company | [[kachinsky-anvil|Anvil]] |
| Kind | Heavy machines |
| Met as | first battle of a day |

**What to do**

Damage against heavy machines pays off. Meet them at home.

**The cards it may bring**

[[kachinsky-anvil|Slab]], [[kachinsky-anvil|Girder]], [[kachinsky-anvil|Bumper]], [[kachinsky-anvil|Flail]], [[kachinsky-anvil|Sledge]], [[kachinsky-anvil|Mallet]], [[kachinsky-anvil|Brick]], [[kachinsky-anvil|Derrick]], [[kachinsky-anvil|Millstone]], [[kachinsky-anvil|Stamper]]. Each run draws some of them, no rare ones on the first day.

**Units that do well against these cards**

[[kachinsky-longview|Auger]], [[kachinsky-longview|Awl]], [[kachinsky-spark|Tack]], [[kachinsky-anvil|Anchor]], [[kachinsky-anvil|Pick]], [[kachinsky-anvil|Sledge]]. The best average lead in the [[kachinsky-units|duels]] against all these cards comes first. A duel in which only one side can hit the other counts as even here. Not in the shop of a new game (see [[kachinsky-modes|what opens when]]): [[kachinsky-anvil|Anchor]], [[kachinsky-anvil|Pick]], [[kachinsky-anvil|Sledge]].

### Survey Team

Survey Team is a small opponent of [[kachinsky-longview|Longview]]. Its style: Long range. Their guns reach far, so close in fast.

| Value | Survey Team |
| --- | --- |
| Company | [[kachinsky-longview|Longview]] |
| Kind | Long range |
| Met as | first battle of a day |

**What to do**

Rush the long guns: they fire only slowly.

**The cards it may bring**

[[kachinsky-longview|Lobber]], [[kachinsky-longview|Sieve]], [[kachinsky-longview|Auger]], [[kachinsky-longview|Press]], [[kachinsky-longview|Plumb]], [[kachinsky-longview|Pelter]], [[kachinsky-longview|Dowel]], [[kachinsky-longview|Resin]], [[kachinsky-longview|Awl]], [[kachinsky-longview|Mast]], [[kachinsky-longview|Tripod]], [[kachinsky-longview|Squall]], [[kachinsky-longview|Sail]]. Each run draws some of them, no rare ones on the first day.

**Units that do well against these cards**

[[kachinsky-longview|Coil]], [[kachinsky-longview|Gantry]], [[kachinsky-spark|Tack]], [[kachinsky-anvil|Anchor]], [[kachinsky-anvil|Rake]], [[kachinsky-spark|Shears]]. The best average lead in the [[kachinsky-units|duels]] against all these cards comes first. A duel in which only one side can hit the other counts as even here. Not in the shop of a new game (see [[kachinsky-modes|what opens when]]): [[kachinsky-longview|Coil]], [[kachinsky-longview|Gantry]], [[kachinsky-anvil|Anchor]], [[kachinsky-anvil|Rake]], [[kachinsky-spark|Shears]].

### Relay Office

Relay Office is a small opponent of [[kachinsky-longview|Longview]]. Its style: Repair teams. Small waves come one after another, with repair machines.

| Value | Relay Office |
| --- | --- |
| Company | [[kachinsky-longview|Longview]] |
| Kind | Repair teams |
| Met as | first battle of a day |

**What to do**

Shoot the repair machines first.

**The cards it may bring**

[[kachinsky-longview|Mast]], [[kachinsky-longview|Resin]], [[kachinsky-longview|Patch]], [[kachinsky-longview|Lobber]], [[kachinsky-longview|Auger]], [[kachinsky-longview|Sieve]], [[kachinsky-longview|Coil]], [[kachinsky-longview|Bobbin]]. Each run draws some of them, no rare ones on the first day.

**Units that do well against these cards**

[[kachinsky-anvil|Anchor]], [[kachinsky-longview|Coil]], [[kachinsky-longview|Gantry]], [[kachinsky-spark|Tack]], [[kachinsky-anvil|Rake]], [[kachinsky-anvil|Trivet]]. The best average lead in the [[kachinsky-units|duels]] against all these cards comes first. A duel in which only one side can hit the other counts as even here. Not in the shop of a new game (see [[kachinsky-modes|what opens when]]): [[kachinsky-anvil|Anchor]], [[kachinsky-longview|Coil]], [[kachinsky-longview|Gantry]], [[kachinsky-anvil|Rake]].

### The Stampede

The Stampede is a boss opponent of [[kachinsky-spark|Spark]]. Its style: Boss of speed. They come early, fast and again and again. Hold first.

| Value | The Stampede |
| --- | --- |
| Company | [[kachinsky-spark|Spark]] |
| Kind | Boss of speed |
| Met as | boss of a day |
| Boss machine | [[kachinsky-units|Stampede]] |

**What to do**

Defend the first two waves, expand, then attack with more.

**The cards it may bring**

[[kachinsky-spark|Burr]], [[kachinsky-spark|Dash]], [[kachinsky-spark|Flit]], [[kachinsky-spark|Nail]], [[kachinsky-spark|Tack]], [[kachinsky-spark|Cinder]], [[kachinsky-spark|Chisel]], [[kachinsky-spark|Shears]], [[kachinsky-spark|Clamp]], [[kachinsky-spark|Piston]], [[kachinsky-spark|Kettle]], [[kachinsky-spark|Vault]], [[kachinsky-spark|Tether]]. Each run draws some of them, no rare ones on the first day.

**Units that do well against these cards**

[[kachinsky-longview|Gantry]], [[kachinsky-anvil|Stamper]], [[kachinsky-spark|Fuse]], [[kachinsky-anvil|Anchor]], [[kachinsky-anvil|Flail]], [[kachinsky-spark|Burr]]. The best average lead in the [[kachinsky-units|duels]] against all these cards comes first. A duel in which only one side can hit the other counts as even here. Not in the shop of a new game (see [[kachinsky-modes|what opens when]]): [[kachinsky-longview|Gantry]], [[kachinsky-anvil|Stamper]], [[kachinsky-anvil|Anchor]], [[kachinsky-anvil|Flail]].

### The Builder

The Builder is a boss opponent of [[kachinsky-anvil|Anvil]]. Its style: Boss of stations. They build station after station and bring their army late.

| Value | The Builder |
| --- | --- |
| Company | [[kachinsky-anvil|Anvil]] |
| Kind | Boss of stations |
| Met as | boss of a day |
| Boss machine | [[kachinsky-units|Builder]] |

**What to do**

Expand too, then strike with a full army before minute four.

**The cards it may bring**

[[kachinsky-anvil|Slab]], [[kachinsky-anvil|Rake]], [[kachinsky-anvil|Thistle]], [[kachinsky-anvil|Bolt]], [[kachinsky-anvil|Mallet]], [[kachinsky-anvil|Brick]], [[kachinsky-anvil|Bumper]], [[kachinsky-anvil|Derrick]], [[kachinsky-anvil|Sledge]], [[kachinsky-anvil|Anchor]], [[kachinsky-anvil|Rampart]], [[kachinsky-anvil|Trivet]]. Each run draws some of them, no rare ones on the first day.

**Units that do well against these cards**

[[kachinsky-spark|Burr]], [[kachinsky-anvil|Pick]], [[kachinsky-anvil|Mallet]], [[kachinsky-longview|Awl]], [[kachinsky-anvil|Anchor]], [[kachinsky-longview|Pelter]]. The best average lead in the [[kachinsky-units|duels]] against all these cards comes first. A duel in which only one side can hit the other counts as even here. Not in the shop of a new game (see [[kachinsky-modes|what opens when]]): [[kachinsky-anvil|Pick]], [[kachinsky-anvil|Anchor]].

### The Marksman

The Marksman is a boss opponent of [[kachinsky-longview|Longview]]. Its style: Boss of long guns. They shell you from far away and keep their distance.

| Value | The Marksman |
| --- | --- |
| Company | [[kachinsky-longview|Longview]] |
| Kind | Boss of long guns |
| Met as | boss of a day |
| Boss machine | [[kachinsky-units|Marksman]] |

**What to do**

Rush the long guns with your whole army.

**The cards it may bring**

[[kachinsky-longview|Lobber]], [[kachinsky-longview|Sieve]], [[kachinsky-longview|Auger]], [[kachinsky-longview|Awl]], [[kachinsky-longview|Press]], [[kachinsky-longview|Plumb]], [[kachinsky-longview|Pelter]], [[kachinsky-longview|Dowel]], [[kachinsky-longview|Mast]], [[kachinsky-longview|Resin]], [[kachinsky-longview|Coil]], [[kachinsky-longview|Gantry]], [[kachinsky-longview|Tripod]], [[kachinsky-longview|Bobbin]], [[kachinsky-longview|Sail]]. Each run draws some of them, no rare ones on the first day.

**Units that do well against these cards**

[[kachinsky-longview|Coil]], [[kachinsky-anvil|Anchor]], [[kachinsky-longview|Gantry]], [[kachinsky-spark|Tack]], [[kachinsky-anvil|Rake]], [[kachinsky-longview|Pelter]]. The best average lead in the [[kachinsky-units|duels]] against all these cards comes first. A duel in which only one side can hit the other counts as even here. Not in the shop of a new game (see [[kachinsky-modes|what opens when]]): [[kachinsky-longview|Coil]], [[kachinsky-anvil|Anchor]], [[kachinsky-longview|Gantry]], [[kachinsky-anvil|Rake]].

### The Phalanx

The Phalanx is a boss opponent of [[kachinsky-anvil|Anvil]]. Its style: Boss of heavy blocks. Heavy machines come in one shielded block, seldom but hard.

| Value | The Phalanx |
| --- | --- |
| Company | [[kachinsky-anvil|Anvil]] |
| Kind | Boss of heavy blocks |
| Met as | boss of a day |
| Boss machine | [[kachinsky-units|Phalanx]] |

**What to do**

Bring damage against heavy machines, and expand between blocks.

**The cards it may bring**

[[kachinsky-anvil|Girder]], [[kachinsky-anvil|Bumper]], [[kachinsky-anvil|Slab]], [[kachinsky-anvil|Derrick]], [[kachinsky-anvil|Mallet]], [[kachinsky-anvil|Flail]], [[kachinsky-anvil|Sledge]], [[kachinsky-anvil|Millstone]], [[kachinsky-anvil|Canopy]], [[kachinsky-anvil|Stamper]]. Each run draws some of them, no rare ones on the first day.

**Units that do well against these cards**

[[kachinsky-longview|Auger]], [[kachinsky-longview|Awl]], [[kachinsky-spark|Tack]], [[kachinsky-anvil|Anchor]], [[kachinsky-anvil|Pick]], [[kachinsky-anvil|Sledge]]. The best average lead in the [[kachinsky-units|duels]] against all these cards comes first. A duel in which only one side can hit the other counts as even here. Not in the shop of a new game (see [[kachinsky-modes|what opens when]]): [[kachinsky-anvil|Anchor]], [[kachinsky-anvil|Pick]], [[kachinsky-anvil|Sledge]].

### Restless Crew

Restless Crew is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. They hardly give you a minute to breathe.

| Value | Restless Crew |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### Greed Hunters

Greed Hunters is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. They punish whoever grows too fast.

| Value | Greed Hunters |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### Titan Builders

Titan Builders is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. Their small army only buys time for something huge.

| Value | Titan Builders |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### First Minute Mob

First Minute Mob is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. They are at your door before you are ready.

| Value | First Minute Mob |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### Mending Crowd

Mending Crowd is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. They walk close together and repair each other.

| Value | Mending Crowd |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### Sky Thieves

Sky Thieves is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. Look up: they come where your army is not.

| Value | Sky Thieves |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### Decoy Crew

Decoy Crew is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. What you see first is not what they count on.

| Value | Decoy Crew |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### The Big Bang

The Big Bang is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. They save everything for one great moment.

| Value | The Big Bang |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### Counter Guard

Counter Guard is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. They let you come to them, then they hit back.

| Value | Counter Guard |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### Doorstep Gang

Doorstep Gang is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. They bet everything on the first minutes.

| Value | Doorstep Gang |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### Thunder Fleet

Thunder Fleet is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. Small visits buy time for something big in the air.

| Value | Thunder Fleet |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### Rolling Fortress

Rolling Fortress is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. They fence themselves in, then they roll out slowly.

| Value | Rolling Fortress |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### Final Hour

Final Hour is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. They have set a time, and then all of them come.

| Value | Final Hour |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### Creeping Guns

Creeping Guns is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. Quick visitors first, then long guns move closer step by step.

| Value | Creeping Guns |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### Three Fronts

Three Fronts is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. Watch the small groups, not only the big one.

| Value | Three Fronts |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### Hidden Blade

Hidden Blade is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. Somebody hides near you early. After that they take their time.

| Value | Hidden Blade |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### The Campers

The Campers is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. They settle down before your door and do not leave.

| Value | The Campers |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

### Tightening Net

Tightening Net is an opponent for [[kachinsky-modes|practice]]: a whole battle with stations and ore, outside of any run. They nibble everywhere and take the field bit by bit.

| Value | Tightening Net |
| --- | --- |
| Met in | [[kachinsky-modes|Practice]] |
| Target time | 5 minutes |

**What stays secret**

The game does not tell how it fights or what it brings. Its plan is named after the battle.

## How it does it
Nobody types this page. The script `tools/wiki_export.sh` of the game makes it from the wiki in the game, which reads every number from the data and the rules themselves. After a change of the game the script runs again. Corrections belong into the game (`data/wiki.json` for texts, `data/units.json` for values), not here.

## Where it sits in the pipeline
It belongs to [[kachinsky]]. The other pages of this set: [[kachinsky-units]], [[kachinsky-spark]], [[kachinsky-anvil]], [[kachinsky-longview]], [[kachinsky-fields]], [[kachinsky-difficulty]], [[kachinsky-modes]], [[kachinsky-rules]], [[kachinsky-controls]].

## Who receives its output
[[giovanni]], who plays the game and decides about it, and every instance of [[claude-code]] that works on it.
