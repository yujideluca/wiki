---
id: ralexandria-scene-protocol
title: Ralexandria scene protocol (text, picture or animation, and how a scene is developed)
aliases: [SCENE-PROTOCOL, scene_protocol.py, scene_motion.py, RV-24, BD-8, form decision, silent test, key frames, old-scenes.txt, docs/forms]
kind: process
project: ralexandria
status: active
fed_by: []
feeds: []
sources: [ralexandria:docs/SCENE-PROTOCOL.md, ralexandria:tools/scene_protocol.py, ralexandria:tools/scene_motion.py, ralexandria:tests/test_scene_protocol.py, ralexandria:tests/test_scene_motion.py, ralexandria:docs/forms/old-scenes.txt]
reviewed: 2026-12-18T03:04Z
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

Each scene has a record in `docs/forms/<entry>.md`. `tools/scene_protocol.py` checks that record without a language model: all fields are filled, both decisions are for an animation, and each quoted sentence stands word for word in the entry. The project's quality gate (the one script that defines "passing") fails for a registered scene without a complete record (requirement RV-24). The 191 scenes drawn before the protocol are named in `docs/forms/old-scenes.txt` and wait for their own decision; the gate accepts them until then.

`tools/scene_motion.py` reads a recording made by [[ralexandria-scene-compare]] and prints how much of a scene's loop anything but text changes (requirement BD-8). On 2026-12-17 the drawing changed during at most 31 % of the loop in 18 of the 19 slider choices of the spinal canal scenes.

## Steps
1. The writer of the entry writes question, answer and chain; the output is the record's first part.
2. Two fresh instances choose the form; if they differ, the simpler one wins.
3. The steering session runs `python3 -I tools/scene_protocol.py check <scene id> form`.
4. A reference instance collects how textbooks and teaching videos show the mechanism.
5. One instance draws 4 to 8 key frames, two others take the silent test; `check <scene id> build` must pass.
6. A builder writes the scene code from the tested frames.
7. Two fresh instances take the silent test on the finished scene; motion and captions are checked; `check <scene id> done` must pass.
8. The entry's one review asks whether the scene is true and earned its place.
9. Giovanni's objection sends a scene back to the first step and changes the rule that let it through.

## Where it sits in the pipeline
After the text of an entry is written and before its figures, scenes and review.

## Who receives its output
The instances that draw figures and scenes ([[ralexandria-scene-pipeline]]).

## Notes
State on 2026-12-17: no scene has gone through all stages yet. The form decision and the silent test were tried on existing passages and scenes. In the silent test of five finished scenes both readers found that the drawing does not show what drives the movement. An artificial intelligence sees an animation only as single pictures, so these tests find missing steps but cannot show that movement teaches better than still pictures.
