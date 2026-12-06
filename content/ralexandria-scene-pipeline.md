---
id: ralexandria-scene-pipeline
title: Ralexandria scene pipeline (references, build brief, proof by stills)
aliases: [scene references, SCENE-REFERENCE-BRIEF, SCENE-BUILD-BRIEF, scenes after references, RX-86, RX-87]
kind: process
project: ralexandria
status: active
fed_by: []
feeds: []
sources: [ralexandria:docs/SCENE-REFERENCE-BRIEF.md, ralexandria:docs/SCENE-BUILD-BRIEF.md, ralexandria:CLAUDE.md, ralexandria:docs/REQUIREMENTS.md, ralexandria:tests/test_scenes.py, ralexandria:frontend/src/Px.elm, ralexandria:frontend/src/Scenes.elm, ralexandria:frontend/static/style.css, ralexandria:tools/scene_shot.py, ralexandria:docs/scene-references/ir-ionization.md, ralexandria:docs/scene-references/ir-photoelectric-compton.md, ralexandria:docs/scene-references/ir-time-distance-shielding.md, ralexandria:docs/scene-references/pet-annihilation-coincidence.md, ralexandria:docs/scene-references/pet-attenuation.md, ralexandria:docs/scene-references/pet-fdg-trapping.md, ralexandria:frontend/src/InteractionParts.elm, ralexandria:frontend/src/SceneCoincidenceParts.elm, ralexandria:frontend/src/SceneFdgModel.elm, ralexandria:frontend/src/PetAttenuation.elm]
reviewed: 2026-12-06T21:00Z
memory: []
---

## What it is
The way an animated scene of [[ralexandria]] is made since 2026-12-06. A scene is a small animation inside an encyclopedia entry (for example the path of a photon through an atom), drawn in the site's pixel style, with play and pause, a time slider and sliders for the quantities it shows. Giovanni decided that scenes are based on the schematic pictures and the YouTube teaching videos that already show the phenomenon, so that a learner recognises in the scene the picture a textbook or a lecture uses (rule 8 in the project's `CLAUDE.md`, requirement RX-87). The same day he allowed larger labels, which became requirement RX-86. The work is split into two steps, each done by a new Claude instance that is given one written brief, plus a proof by pictures.

## Flow
trigger t1: An entry explains a physical phenomenon and needs a scene, or an old scene is to be redrawn | [[ralexandria]]
step s1: A new instance collects and describes pictures and videos of the phenomenon | [[ralexandria-scene-pipeline]]
step n1: The notes file docs/scene-references/<scene id>.md is committed
step s2: A second instance draws or redraws the scene code in its own worktree | [[ralexandria-scene-pipeline]]
step s3: It takes stills of every moment and slider choice and looks at each | [[ralexandria-scene-shot]]
decide d1: Is every still clean (nothing covered, cut off or unreadable)?
step s4: It repairs the drawing and takes the stills again
step s5: It commits on its branch; the tests and the quality gate run | [[ralexandria]]
product p2: A scene that follows the references and the text rules

t1 -> s1
s1 -> n1
n1 -> s2
s2 -> s3
s3 -> d1
d1 -no-> s4
s4 -> s5
d1 -yes-> s5
s5 -> p2

## What it does
It turns a requirement ("the scene must show this") into a scene that looks like what teachers already draw, with text a phone can read, and it leaves written proof that this was checked. The two briefs are plain Markdown files in the repository's `docs/` folder; a brief is the complete written task given to one instance, so that the instance needs no other context.

## How it does it
**Steps**

1. **Giovanni or the steering session names the scene.** Output: a scene id (for example `pet-attenuation`), its requirement in `docs/REQUIREMENTS.md` (RX means "Ralexandria requirement"; each requirement has a test whose comment is `REQ <ID>`) and the entry in `content/` whose fenced block `scene <id>` holds the scene.
2. **The reference instance works from `docs/SCENE-REFERENCE-BRIEF.md`.** It writes no scene code. It reads the requirement and the entry text around the scene, then collects 3 to 5 schematic drawings (first from open sources: the local source bank, open-access articles and textbooks, Wikimedia Commons) and 3 videos that animate the phenomenon itself. Downloaded files stay in `data/scene-refs/<scene id>/`, which git ignores. For videos the brief gives `yt-dlp` (a command-line video downloader) and `ffmpeg` (cuts still pictures from a video file), with 10 seconds between requests to YouTube. YouTube refused the downloads with HTTP 403 (the web's "forbidden" answer) on 2026-12-06; the brief says not to work around it but to watch the video as a viewer in Chrome: open the watch page in a new tab, set the playing position with a one-line page script, pause, take a half-size screenshot, step through the relevant part every 3 to 6 seconds, click no advertisement, close the tab. A video that could not be watched either way is listed as "not seen". Output: `docs/scene-references/<scene id>.md`, committed, with six parts: References, How they show it, Shared conventions, Storyboard proposal, Differences from the current scene, Not taken over. It holds no copied picture and no long quotation. Nothing the references show may enter the scene if the entry does not state it.
3. **The build instance works from `docs/SCENE-BUILD-BRIEF.md`.** It changes one scene: its Elm module in `frontend/src/` (Elm is the front end's language) and its tests in `frontend/tests/SceneTests.elm`. It works in its own git worktree (a second checked-out copy of the repository on its own branch, so several instances can build at once), commits there by file path, and never pushes or touches `main`. Rules it keeps: the scene's requirement and tests stay binding (a test may change only where the drawing's model changed); nothing is shown that the entry does not state; a value the entry does not give is a teaching value, and the report must say if one was added; no module longer than 600 lines (so the model goes into a second module); the project's six-colour palette only, one meaning per colour in a scene.
4. **Text rules (RX-86).** The stage (the drawing area) is 320 by 220 units and a phone shows it 320 pixels wide, so one unit is one pixel there. `Px.label` writes text 10 units tall and about 6 units wide per character, and moves a label sideways so that it stays on the stage. In the drawing there are only names of parts and short values (about 24 characters at most) next to what they name. Sentences go into the caption line above the drawing (the second argument of `Px.frame`, one sentence for the present moment, about 110 characters at most). The caption line keeps room for three lines, so the drawing does not jump when a caption wraps on a phone. No label may cover another label or part of the drawing at any moment of the loop or for any slider value, and no `font-size` is under 10. Before 2026-12-06 the text was 5 units tall.
5. **Proof by stills.** The build instance runs [[ralexandria-scene-shot]] with its own build, takes stills at every beat of the loop (first and last moment included), for every choice of every slider (both ends and one middle value of a continuous slider) at width 390, and once at width 1200, and looks at every still. It repairs and repeats until each one is clean. The stills are not committed.
6. **Handing back.** The instance's last message gives the branch and commit, the files changed, the list of stills looked at (times, slider values, widths) with one line each, and anything it could not make clean.
7. **Tests.** `tests/test_scenes.py` checks two requirements without a browser. RX-86: no Elm module sets text smaller than 10 and the `.px-label` rule in `frontend/static/style.css` sets no size of its own. RX-87: every scene registered in `frontend/src/Scenes.elm`, except the six drawn before the step existed (`anode-heel`, `beam-hardening`, `chemical-shift`, `aliasing`, `diffusion-b-value`, `mri-weighting`), has a notes file with all six parts and at least one `https://` reference. The front-end tests in `SceneTests.elm` check the label placement.

**What this produced on 2026-12-06** (commits `deaf5f9` to `ac2fc3f` of the repository): the six older scenes had their text laid out again for 10-unit labels, and the six newer ones (`ir-ionization`, `ir-photoelectric-compton`, `ir-time-distance-shielding`, `pet-annihilation-coincidence`, `pet-fdg-trapping`, `pet-attenuation`) were redrawn after their reference notes. Each of the six has its notes file in `docs/scene-references/` (named `<scene id>.md`, from 220 to 340 lines). Four new Elm modules hold parts that were moved out of the scene modules to stay under 600 lines: `InteractionParts.elm` (atom, wavy photon, hit mark and electron paths of the photoelectric and Compton scene), `SceneCoincidenceParts.elm` (beat times, wave packet, label placement and side panel of the PET coincidence scene), `SceneFdgModel.elm` (the model of the FDG scene: cell, molecules, their fate and the door positions) and `PetAttenuation.elm` (the model of the attenuation scene: the body as a small grid of pixels, how many photon pairs reach the detectors, the CT correction). The notes file of `pet-attenuation` records one weak spot: no video found animates the loss of photon pairs with depth across a body with an even tracer, so that part rests on clinical images and the entry text. Details of the scenes are in [[ralexandria]].

## Where it sits in the pipeline
It sits inside the writing of a physics or technology entry of [[ralexandria]]: the entry's text and sources come first, the scene follows from them, and the entry is not finished without its scenes. The stills come from [[ralexandria-scene-shot]].

## Who receives its output
The notes files and the scene code are read by the next instance that redraws a scene, and the scenes are read by the site's learners and by Giovanni.

## Notes
Not verified by this page's author: that the briefs were followed in every detail by each instance (the commit messages say so, the briefs' outputs were not re-run); how a worktree branch reaches `main` (the build brief only says the instance never pushes or touches `main`).
