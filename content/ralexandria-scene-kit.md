---
id: ralexandria-scene-kit
title: Scene kit and scene module layout (Kit.elm, ADR-0009)
aliases: [Kit.elm, scene kit, shared kit for scene code, ADR-0009, RX-200, BD-4, BD-6, three modules by job, Scene Text module, Scene Model module, scene registry form, Scenes.elm registry, KitTests]
kind: module
project: ralexandria
status: active
location: ralexandria:frontend/src/Kit.elm
fed_by: []
feeds: []
sources: [ralexandria:frontend/src/Kit.elm, ralexandria:frontend/tests/KitTests.elm, ralexandria:frontend/src/Scenes.elm, ralexandria:tools/scene_files.py, ralexandria:tests/test_scenes.py, ralexandria:docs/adr/0009-one-shared-kit-for-scene-code.md, ralexandria:docs/SCENE-BUILD-BRIEF.md, ralexandria:docs/REQUIREMENTS.md, ralexandria:pipeline-check.toml]
reviewed: 2026-12-15T15:56Z
memory: []
---

## What it is
`Kit.elm` is one Elm module (Elm is the language of the front end of [[ralexandria]]) that holds the parts every animated scene of that site needs: the six colours of the site's palette and the small helpers that draw layers, fade a group in or out, fade a label in, pick the caption for a moment, and draw lines and rectangles. An animated scene is a short, changing drawing in an entry, with a slider or two and a caption line (see [[ralexandria-scene-pipeline]]). Before 2026-12-14 there was no such shared module, so each scene carried its own copies of these parts. This page also describes how a scene's code is laid out in files, because the kit and that layout were decided together, in ADR-0009 (an architecture decision record, a short file in `docs/adr/` of the project that states one decision and its reasons; see [[glossary]]).

## What it does
**The problem it solves.** The steering session measured the scene code at main 50ab3c7 (2026-12-14, as ADR-0009 records): 213 scene files with 79,279 lines in all, although a built scene is small (about 2 KB gzipped, that is, after compression for download). Of those lines about 25 % were code longer than 12 characters; 26 % were blank, 28 % very short (the layout tool `elm-format` puts one list item on each line), 18 % single numbers and caption sentences each written as a documented definition of about 7 lines, and 9.4 % were word-for-word copies between scenes (the palette tones in up to 67 files, `layer` in 61, `fadeG` in 57). A palette change on 2026-11-19 had touched about 100 files with no check that none was missed. The quality gate (the one script, `tools/quality_gate.sh`, that defines "passing") refuses any file of 600 lines or more (`pipeline-check.toml`, limit 600); seven scene files stood between 590 and 599 lines.

**What the kit offers** (the names are the module's exports; the colour values are in `Kit.elm`):
- the six tones `wine`, `orange`, `cream`, `pale`, `grey` and `ground` (the colour of the stage itself);
- layers and fading: `layer`, `plainLayer`, `fadeG` (a group at an opacity held between 0 and 1), `named`, `fadeLabel`;
- the fade-in of labels: `appearTime` (0.6 seconds), `appear`, `labelOpacity` and the records `Label` and `Leader`;
- the caption timeline: `latest`, which returns the item of the last pair whose start time is at or before the time, or a default when there is none;
- small drawing helpers: `Pt`, `Box`, `dist`, `points`, `pointsOf`, `rect`, `line`, `thinLine`, `paleLine`, `segment`, `segmentWith`.
The smooth step (an easing curve that eases a value from 0 to 1) stays `Px.ease` in the older stage module `Px.elm`; scenes import it from there.

**Used by several scenes but not yet in a shared module (open, as the steering session reported on 2026-12-15).** Two drawing parts of the positron emission tomography (PET) scenes and one helper are used by several scenes but live in no shared module: the dot for fluorodeoxyglucose (FDG, the sugar that carries the radioactive tracer), the PET picture frame with its key "more is brighter", and `InteractionParts.dashed` (a dashed line, in `frontend/src/InteractionParts.elm`; read in the code: `SceneInteraction.elm` imports it, and `SceneAdrenalNewbornEcho.elm` defines a `dashed` of its own). `Kit.elm` holds none of the three. A second open point: the scene `muscle-fdg-uptake` draws uptake dark (its reference notes say "uptake = dark on the grey scale"), while the other PET scenes draw more tracer brighter, so the key of that picture is the reverse of the others.

**Rules for scene code** (from ADR-0009 and `docs/SCENE-BUILD-BRIEF.md`):
1. A scene imports the kit by name (`import Kit exposing (fadeG, layer, pale)`) and never defines a tone or a kit helper itself. A colour with a role in the scene is written as the kit's tone (`boneTone = pale`), never as a hex literal (a colour written as `"#RRGGBB"`).
2. A copy goes, a variant stays. A local definition was replaced only when it behaves exactly like the kit's. Variants held by fewer than five modules, or with other behaviour (for example `appearTime` of 0.5 seconds in 21 modules), stay local. The kit holds only what five or more modules shared.
3. A scene is made of up to three modules by job: `Scene<Name>.elm` holds the drawing and its `def`, `Scene<Name>Model.elm` its geometry and motion, `Scene<Name>Text.elm` what the scene says and when (caption sentences, the caption timeline, label texts and places, start times). A module is split when it reaches 480 lines; the split-off fourth module is named for its job, for example `SceneCanalPostureFlavum.elm` (the second drawing of the posture scene) and `SceneCanalNeckMriFigure.elm` (the figure of the neck MRI scene, MRI being magnetic resonance imaging), both of the entry `spinal-canal` (2026-12-15). If a module has no text part, or too little of it, it is split by another single job and named for it (for example `SceneCtBpFilter`, `ScenePvDopplerTrace`). Neither the text nor the model module imports the drawing module.
4. The registry `frontend/src/Scenes.elm` has one import line and one line `( "<id>", <Module>.def )` per scene, in a list that `Dict.fromList` turns into the lookup the site uses (a dictionary, a table from names to values). It had 4 lines per scene (474 lines) and now has 28 lines plus 2 per scene: 258 lines for 115 scenes on 2026-12-14, and 292 lines for 132 scenes and 338 lines for 155 scenes on 2026-12-15 (counted in `Scenes.elm`; 28 plus 2 per scene still holds). It reaches 480 lines at 226 scenes (600 at 286); the ADR says it is then cut into a second registry module. `tools/scene_files.py` (which builds the scene files, see [[ralexandria-scene-pipeline]]) reads only this line form and refuses every other, including the earlier `case` form, a pair over two lines and a scene id twice (requirement BD-3).

**What enforces it.** A requirement tag (`REQ <ID>`) is a comment in a test that names the requirement in `docs/REQUIREMENTS.md` the test checks. The gate runs these tests without a model:
- RX-200 (the kit and the unchanged drawing): `frontend/tests/KitTests.elm`, five tests: the six tones, the label fade-in and the smooth step, `latest`, the `points` text, and that the drawing helpers make the same element whatever their argument names are.
- BD-4 (no local copy of the kit), `tests/test_scenes.py`: fails when a scene module defines a top-level tone or a helper under a kit name with the kit's body, and, since step 2, on any `"#RRGGBB"` literal in scene code (comments not counted) that equals a tone, in either letter case. Each check has a test with a planted fault.
- BD-6 (no module of 480 lines or more), `tests/test_scenes.py`: fails on every scene module of 480 lines or more; tested with a planted module of 480 lines (fails) and one of 479 (passes).
Both checks find the scene modules by walking the imports from `Scenes.elm`, so a new module needs no change in them.

**How the move was proved.** A move that must change nothing a reader sees is proved by [[ralexandria-scene-compare]]: it recorded every registered scene of the build before and after each step. Both steps showed 0 differences (step 2: 115 scenes, 45,749 states), as the commit messages report; the command and its limits are on that page.

## How it does it
ADR-0009 describes the work in two steps, both decided by Giovanni on 2026-12-14 (he said "restructure"; GitHub issues 1, 2 and 3 of the project):
- Step 1 (commits `6550146` and `d5d6d1c`): the ADR, the requirements, `Kit.elm` (254 lines), and 180 scene modules moved onto it with a one-off script that was not kept. Scene files went from 79,279 to 75,811 lines. 19 caption lookups written in other spellings now call `Kit.latest`; the many `if t < a then ... else if t < b ...` chains stay, because each is a scene's own script, and new scenes use `latest`.
- Step 2 (commit `b811e02`): 41 modules of 480 lines or more were split (the 39 scene modules at that size, plus `GammaCamera.elm` and `PetAttenuation.elm`, which scenes use), adding 55 modules. The definitions moved unchanged: the commit says all 6,384 top-level definitions are the same before and after, apart from module names and the tone literals. The registry took its two-line form, and 302 hex literals that equalled a tone were written as the kit's tone.
Result on 2026-12-14 (read from the files): 266 scene modules with 75,473 lines, the largest 479 lines (`SceneRibsObliqueModel.elm`). GitHub issues 1, 2 and 3 are closed (read with `gh issue list`).

The rules held for the next 17 scenes (the entries `appendix-1` and `spinal-canal`, 2026-12-15): every new scene came as `Scene<Name>.elm`, `…Model.elm` and `…Text.elm`, in the one-line registry form. Read on 2026-12-15: 323 files named `Scene*.elm` (269 at commit `b811e02`; the count includes `Scene.elm` and `Scenes.elm`) with 89,492 lines in all, the largest still 479 lines, and 132 registered scenes. The same held for the next 23 scenes (`axis-c2` and `blood-brain-barrier-3`, later on 2026-12-15, no change to `Kit.elm`): read on that day, 402 files named `Scene*.elm` (the 79 new modules added; some scenes have a fourth module named `…Flow`, `…Dots` or `…Shape`) with 107,933 lines in all, the largest still 479 lines, and 155 registered scenes. One module (`SceneBbbSpectTracers`) was split into a `…Flow` module to get below 480 lines, and `tools/scene_compare.py` showed 0 differences for that split, as its commit message says.

One colour that is not a palette tone remains in scene code: `"#3a4f53"` in `frontend/src/SceneAliasing.elm` (line 146 when the ADR was written); the ADR names it as a finding for the owner.

## Where it sits in the pipeline
It is the shared base of the scene code that [[ralexandria-scene-pipeline]] produces: a build instance of that pipeline imports it, and the gate checks the result. The drawing primitives it uses (`Px.n`, `Px.label`, `Px.ease`) are in `Px.elm`; the page [[ralexandria]] describes the whole project.

## Who receives its output
Every scene module (they import it) and the people or Claude instances that write or change scenes. Readers of the site never see it: the drawing is meant to be unchanged.

## Functions
- `Kit.wine`, `orange`, `cream`, `pale`, `grey`, `ground`: the six palette tones as colour strings.
- `Kit.layer`, `plainLayer`: a named SVG (Scalable Vector Graphics, the drawing format of the stage) group; the name goes in a `data-layer` attribute so a reader of the markup or a test can tell what the group is.
- `Kit.fadeG`, `named`, `fadeLabel`: a group, a label's group, or one label at an opacity held between 0 and 1.
- `Kit.appearTime`, `appear`, `labelOpacity`: fade-in over 0.6 seconds from a start time; `Label` (text, place, optional leader line, start) and `Leader` (a line from one point to another).
- `Kit.latest`: the caption (or any item) of the last timeline pair that has started.
- `Kit.Pt`, `Box`, `dist`: a point, a box and the distance between two points.
- `Kit.points`, `pointsOf`: a list of points as the `points` value of an SVG shape, each number to one decimal.
- `Kit.rect`, `line`, `thinLine`, `paleLine`, `segment`, `segmentWith`: a rectangle and five ways to draw a line (by coordinates or by two points; one unit wide; pale; with an opacity and extra attributes).

## Notes
Not verified by this page's author: that nothing a reader sees changed (the counts come from the commit messages and the ADR; [[ralexandria-scene-compare]] was not run for this page); that the gate is green on the current tree (the gate was not run here); how the scenes look on a phone (the ADR and commits say nothing was looked at on the phone or as stills). The counts of 132 registered scenes and the 292-line registry were read from `Scenes.elm` on 2026-12-15 (the 115 scenes and 258 lines of 2026-12-14 are from the commit message); the line counts of the scene files were counted here with `wc -l` on 2026-12-14.
