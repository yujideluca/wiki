---
id: ralexandria-scene-protocol
title: Ralexandria scene protocol (text, picture or animation, and how a scene is developed)
aliases: [frames block, frames <scene id>, RX-277, RV-25, KF, ## Frames, SCENE-PROTOCOL, scene_protocol.py, scene_motion.py, RV-24, BD-8, form decision, silent test, key frames, old-scenes.txt, docs/forms]
kind: process
project: ralexandria
status: active
fed_by: []
feeds: []
sources: [ralexandria:docs/SCENE-PROTOCOL.md, ralexandria:tools/scene_protocol.py, ralexandria:tools/scene_motion.py, ralexandria:tests/test_scene_protocol.py, ralexandria:tests/test_scene_motion.py, ralexandria:docs/forms/old-scenes.txt, ralexandria:docs/forms/spinal-canal.md, ralexandria:docs/forms/lunate-1.md, ralexandria:docs/forms/atlas-c1.md, ralexandria:docs/forms/metatarsal.md, ralexandria:docs/REQUIREMENTS.md, ralexandria:docs/REVIEW-CHECKLIST.md, ralexandria:tools/scene_files.py, ralexandria:tools/review.py, ralexandria:frontend/src/Frames.elm, ralexandria:frontend/tests/FramesTests.elm, ralexandria:frontend/src/SceneApp.elm, ralexandria:frontend/static/scene-loader.js, ralexandria:reviews/spinal-canal.scenes.md, ralexandria:reviews/spinal-canal.scenes.repairs.md]
reviewed: 2026-12-24T12:41Z
memory: []
---

## What it is
The rules that decide whether a piece of information in [[ralexandria]], a radiology encyclopedia, is explained by text, by a picture or by an animated scene (a small animation inside an entry), and the stages a scene passes until it is finished. Giovanni asked for it on 2026-12-17 after finding that the scenes of the entry on the spinal canal either lacked steps or showed nothing that moves. The older page [[ralexandria-scene-pipeline]] describes the tools and the history of scene building; where the two differ, this protocol wins.

## Flow
trigger t1: An entry explains a mechanism, or an old scene is looked at again | [[ralexandria]]
step s1: The writer notes the learning question and every link of the chain with its cited sentence
step s2: Two fresh Claude instances choose the form, apart from each other
decide d1: Do both choose an animation?
product p1: Text, a picture, pictures side by side or a picture series
step s3: Key frames are drawn as still pictures, before any code
decide d2: Do two fresh instances understand them without words?
step s4: The scene is built from the tested frames | [[ralexandria-scene-pipeline]]
step s5: The finished scene is tested without words again and its record is checked
product p2: A scene with a complete record

t1 -> s1
s1 -> s2
s2 -> d1
d1 -no-> p1
d1 -yes-> s3
s3 -> d2
d2 -twice no-> p1
d2 -yes-> s4
s4 -> s5
s5 -> p2

## What it does
It asks for the simplest form that does the job: text before picture, picture before animation. An animation is chosen only when four conditions hold: the course of the change is the lesson, every step is backed by a cited sentence, the movement exists in the body, the machine or the physics, and it is large enough to see.

The "chain" is the list of links an explanation needs: the normal state, the trigger, each step with what drives it, the result in the body, and the result on the image or for the patient. A missing link is researched first; if no source gives it, the simpler form is used.

## How it does it
The file `docs/SCENE-PROTOCOL.md` holds nine stages, each with a pass condition and the stage a failure goes back to. In the "silent test" two Claude instances that know nothing of the scene see its pictures without captions and write down what the drawing shows. They must name the trigger, every step with its driver, and the result.

Each scene has a record in `docs/forms/<entry>.md`. `tools/scene_protocol.py` checks that record without a language model: all fields are filled, both decisions are for an animation, and each quoted sentence stands word for word in the entry. The project's quality gate (the one script that defines "passing") fails for a registered scene without a complete record (requirement RV-24). The scenes drawn before the protocol are named in `docs/forms/old-scenes.txt` and wait for their own decision; the gate accepts them until then. On 2026-12-18 `python3 -I tools/scene_protocol.py gate` printed "181 old scenes wait" (the file has 181 scene lines; 184 scenes are registered and the build writes 36 scene files, so three scenes have a record).

`tools/scene_motion.py` reads a recording made by [[ralexandria-scene-compare]] and prints how much of a scene's loop anything but text changes (requirement BD-8). On 2026-12-17 the drawing changed during at most 31 % of the loop in 18 of the 19 slider choices of the spinal canal scenes.

### The frames block: still pictures of an old scene
When the form decision of an old scene is pictures side by side (row D) or a numbered picture series (row E) in the protocol's table of forms, the scene's existing drawing can serve as the pictures. A `frames <scene id>` block in the entry (requirement RX-277) shows chosen states of the registered scene as still pictures, all at once, with no play button, slider or motion; the scene's own title and caption line are hidden. The block is a fenced block (between ``` marks) like a scene block:

```
frames canal-ct-slice-gaps
1=0 t=17 | Slices angled through the discs leave a gap at the level of the fragment.
1=1 t=17 | Contiguous slices leave no gap: one crosses the fragment.
note | Schematic, not to scale; the slices and the fragment are drawn only so that the difference can be seen.
```

(This example is the one in `docs/SCENE-PROTOCOL.md`; that scene has since been removed.) Each of 1 to 5 picture lines is `[N=VALUE ...] t=SECONDS | Caption`: N counts the scene's own sliders from 1, a slider not named keeps its first value, there is exactly one time, and the caption is a whole sentence. At most one last line `note | text` says what is drawn only so that it can be seen. Pictures stand side by side on a wide screen and below each other at 390 px; captions are numbered below the pictures when there are two or more. A block that breaks a rule, or names a slider the scene lacks, shows one plain line with the reason instead of the pictures.

How the parts handle it:
- Drawing: the entry's scene file holds the scene's code for a `frames` block too (requirement BD-3, counted by `tools/scene_files.py`); the element `rx-scene` of `frontend/static/scene-loader.js` passes the block's lines as a `frames` attribute, and `frontend/src/SceneApp.elm` draws `frontend/src/Frames.elm` instead of the animated scene. `tools/scene_files.py parse_frames` and `Frames.parse` follow the same rules.
- Record and gate (RV-24): the record is a part `## Frames <id>` in `docs/forms/<entry>.md` with the fields Question, Answer, Decision 1, Decision 2 (D or E; F or G would make an animation) and Difference marked (where the difference is marked or labelled). The gate asks for it in place of the animation record when no `scene` block shows the scene any more, and for both records while both kinds of block stand. A scene on the list of old scenes waits in either case. A frames block that breaks the block rules fails the gate.
- Review (RV-25): in an entry marked `review: passed`, a frames block added or changed after the review is reviewed like a scene added later (`python3 -I tools/review.py --scenes`, then `--close --scenes`). Its fingerprint stands in `reviews/scenes.json` under the key `frames:<id>`. The reviewer gets K1, K2, K3, K5 and K6 of `docs/REVIEW-CHECKLIST.md` for each picture and its caption, not K4, K7, K8 or K9, and the question KF in their place: the pictures are in the same view and scale, the difference the captions name can be seen in the drawing and is marked or labelled, and no picture can be mistaken for another state. A report without a line for each of these fails.
- Stills: `python3 -I tools/scene_shot.py ENTRY ID --frames --width 390` (and `--width 1200`) photographs the whole block; see [[ralexandria-scene-shot]]. When the scene block goes, the scene stays registered and its line leaves `docs/forms/old-scenes.txt`.

## Steps
1. The writer of the entry writes question, answer and chain; the output is the record's first part.
2. Two fresh instances choose the form; if they differ, the simpler one wins.
3. The steering session runs `python3 -I tools/scene_protocol.py check <scene id> form`.
4. A reference instance collects how textbooks and teaching videos show the mechanism.
5. One instance draws 4 to 8 key frames, two others take the silent test; `check <scene id> build` must pass.
6. The steering session writes the requirement row into `docs/REQUIREMENTS.md` now, from the chain and the passed frames, and gives its number to the builder in the launch text. A builder writes the scene code from the tested frames. Since 2026-12-21 the builder does not write the row and does not commit; the steering session commits and merges (details and the status "not proven in a real run" on [[ralexandria-scene-pipeline]]).
7. Two fresh instances take the silent test on the finished scene; motion and captions are checked; `check <scene id> done` must pass.
8. The entry's one review asks whether the scene is true and earned its place.
9. Giovanni's objection sends a scene back to the first step and changes the rule that let it through.

## Where it sits in the pipeline
After the text of an entry is written and before its figures, scenes and review.

## Who receives its output
The instances that draw figures and scenes ([[ralexandria-scene-pipeline]]).

## Notes
State on 2026-12-18: no animation has gone through stages 5 to 7 (key frames before code) yet. The entry `spinal-canal`, however, was decided and rebuilt by the protocol on 2026-12-18 (its first real run; record in `docs/forms/spinal-canal.md`). The two instances of stage 2 decided more strictly than Claude's proposal, and no piece was decided as an animation. Seven of its ten scenes were removed: `canal-axial-load-mri`, `canal-ct-slice-gaps`, `canal-epidural-fat-ct` and `canal-myelographic-effect` became text alone, and `canal-sedimentation-sign`, `canal-cervical-dynamic-mri` and `canal-infant-ultrasound-window` were replaced by three real patient images from open articles (CC BY 4.0, a licence that allows reuse with credit) shown as figures (`canal-sedimentation-mri`, `canal-neck-flexion-extension`, `canal-newborn-ultrasound`). Their requirement rows RX-208, RX-209, RX-210, RX-213, RX-214, RX-216 and RX-217 were deleted with their tests. Three stay as frames blocks (RX-277): `canal-posture-width`, `canal-flavum-buckling` and `canal-myelography-contrast`. The scene review of the three blocks (`reviews/spinal-canal.scenes.md`) found 14 faults, two of them major, each answered in `reviews/spinal-canal.scenes.repairs.md` (fixed, or rejected with a reason): the pair of posture pictures lacked the upright picture to compare with. Lesson in the protocol: a pair of pictures needs its reference state, and the note must name every drawing value the removed description named. The form decision and the silent test were also tried on other existing passages and scenes. In the silent test of five finished scenes both readers found that the drawing does not show what drives the movement. An artificial intelligence sees an animation only as single pictures, so these tests find missing steps but cannot show that movement teaches better than still pictures.

Change of 2026-12-21: the instances of the stages above now work from briefs that follow the skill [[skill-parallel-instances]] (a skill is a written procedure that Claude loads for one kind of work). Stage 6 of `docs/SCENE-PROTOCOL.md` now says that the steering session writes the requirement row into `docs/REQUIREMENTS.md` and gives its number to the build instance in the launch text. This has not run on a real scene: it is not proven in a real run, and the next three scene runs are the test runs of the skill.

Second entry, 2026-12-21: `lunate-1` (the lunate, a wrist bone) went through the protocol; record in `docs/forms/lunate-1.md`, commit `1a69d95`. It was chosen because its seven old scenes moved the least of all entries: `tools/scene_motion.py` measured a change during 0 to 25 % of their loops. One fresh instance per scene wrote stage 1 (22 learning questions in all, 12 links of the chains not stated by the entry), and two fresh instances decided stage 2 apart. No piece was decided as an animation. Six scenes stay registered and are shown as still pictures in `frames` blocks: `lunate-deviation-tilt` (three pictures), `lunate-ultrasound-probe` (one labelled picture), `lunate-pie-sign` (two), `lunate-tilt-position` (four), `lunate-kienbock-stages` (a series of five) and `lunate-perilunate-dislocation` (three). The scene `lunate-ulnar-variance-rotation` was removed with its code, its tests, its reference notes and its requirement RX-166, because all three of its pieces are text. The scene review of the six blocks (`tools/review.py --scenes`) passed with 18 minor findings; all were repaired and the review was closed. 174 old scenes still wait in `docs/forms/old-scenes.txt`. This was the first test run of [[skill-parallel-instances]]: 21 instance tasks in four steps, no task had to be repeated and no instance changed a file outside its list. Still not proven: stages 5 to 7 on a real animation, because no piece of this entry was decided as one, and the new pictures have not been looked at on Giovanni's phone.

Third entry, 2026-12-22: `atlas-c1` (the atlas, the first neck vertebra) went through the protocol; record in `docs/forms/atlas-c1.md`, commit `cf37d29`. Its eight old animated scenes gave 31 pieces of information. No piece was decided as an animation. Six scenes stay registered and are shown as still pictures in `frames` blocks; two scenes, `c1-child-dens-cartilage` and `c1-pseudospread`, were removed with their code, registry lines, tests and reference notes (and their requirements RX-184 and RX-186), because all their pieces are text. For the scene `c1-jefferson-burst` a lookup searched for a real open-mouth radiograph of a Jefferson fracture (a break of the atlas ring) under an open licence and found none (only two CT pictures on Wikimedia Commons), so the drawing stands. The scene review of the six blocks (`tools/review.py --scenes`) failed with 21 findings, 1 major and 20 minor. The major one: picture 3 of `c1-jefferson-burst` showed the broken ring beside an unchanged open-mouth view without saying so; it was repaired in the caption and the note. All 21 were answered as fixed and the review was closed. The review also found a scale fault, which was fixed test first: the scene `c1-head-tilt-lateral` was shown at scale 1.3 and not at the 1.25 that its leaders and reference notes use, because the transform wrote the number rounded to one decimal; the new test of RX-182 was seen failing and then passing. 166 old scenes still wait in `docs/forms/old-scenes.txt`. This was the second test run of [[skill-parallel-instances]]. Still not seen: the six picture blocks on Giovanni's phone (only headless Chrome at 390 and 1200 pixels wide); still not proven: stages 5 to 7 on a real animation, because again no piece was decided as one.

Fourth entry, 2026-12-23: `metatarsal` (the metatarsals, the five long bones of the forefoot) went through the protocol; record in `docs/forms/metatarsal.md`, commit `d959e19`. It was the next entry by the order rule (least movement first): `tools/scene_motion.py` measured a change during 0 to 40 % of the loops of its eight old animated scenes. One fresh instance per scene wrote stage 1 (33 pieces of information in all), and two fresh instances decided stage 2 apart; where they differed (5 pieces) the simpler form stands. No piece was decided as an animation. All eight scenes stay registered and are shown as still pictures in `frames` blocks: `mt-fracture-two-views` (three pictures), `mt-stress-fracture-ultrasound` (four), `mt-stress-fracture-time` (two), `mt-torg-stages` (three), `mt-lisfranc-alignment` (three), `mt-freiberg-time` (three), `mt-osteomyelitis-marrow` (two) and `mt-fifth-apophysis` (three). No scene was removed, so no code was removed. For three pieces decided as "a real image" (bone on ultrasound in a child, the Torg types of a stress fracture of the fifth metatarsal on radiographs, and the bone marrow in osteomyelitis, an infection of bone, on MRI) lookups searched for a patient image under an open licence and found none that fits, so the drawings stand; several article pages of PubMed Central answered with a browser check and were not read. The scene review of the eight blocks (`tools/review.py --scenes`) passed with 30 minor findings; all were answered as fixed and the review was closed. Three of them were fixed in scene code: the pointer of the label "periosteal reaction" in `mt-torg-stages` ended on the thin stripe of type I and hid it, and now ends below it (RX-178; the new test was seen failing and then passing); a test comment was outdated; and the pale leader lines of two labels in `mt-osteomyelitis-marrow` were faint where they end on the bright picture, so each end now has a small dark dot (RX-189; these two assertions were added together with the code and were not seen failing first). One finding is answered only in the notes: the entry's own source shows that a normal apophysis (a growth centre at the base of the fifth metatarsal) and a fracture can be seen in the same picture; the reference note and the block's note say so, but the entry text was not changed, because an entry has one review and its sentences are not changed afterwards without Giovanni's word. 158 old scenes still wait in `docs/forms/old-scenes.txt`. This was the third test run of [[skill-parallel-instances]]. Still not seen: the eight picture blocks on Giovanni's phone (only headless Chrome at 390 and 1200 pixels wide); still not proven: stages 5 to 7 on a real animation, because again no piece was decided as one.

Second image search for `metatarsal`, 2026-12-23 (commit `9db549e`): Giovanni asked that, when no open image is found, the search goes on in open anatomy books and open radiology databases. The second search read the figure legends of open articles through the search service of Europe PMC (a free archive of medical articles; the query fields `FIG:` and `LICENSE:` and the full text of each article give the legend and the licence) and asked Open-i, the image database of the U.S. National Library of Medicine, which answered only some requests. The picture files came from the publishers' own pages, because the archive pages refuse automatic downloads. Three real images were added to the entry as figures beside the drawings, each with licence (CC BY 4.0), credit and the list of changes in its caption: `mt-child-bone-ultrasound` (growing bone on ultrasound, an elbow and a knee, not a metatarsal), `mt-marrow-normal-mri` (normal marrow of the heel bone on a T1-weighted and a fat-suppressed picture) and `mt-osteomyelitis-mri` (osteomyelitis of the base of the fifth metatarsal on the same two kinds of picture). For the Torg types of the stress fracture no radiograph named by type was found, so that drawing still stands alone. The anatomy books in the public domain that the project uses contain no such pictures. The three figures were looked at in headless Chrome at 390 and 1200 pixels wide, not on Giovanni's phone, and no review instance has read their captions (the entry had its one review and its scene review before). The rule is recorded in memory as `ralexandria.real-image-search`.
