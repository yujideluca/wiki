---
id: ralexandria-scene-compare
title: scene_compare.py (compare what every scene draws in two builds)
aliases: [scene_compare, tools/scene_compare.py, BD-5, scene comparison, before and after comparison of scenes]
kind: program
project: ralexandria
status: active
location: ralexandria:tools/scene_compare.py
fed_by: []
feeds: []
sources: [ralexandria:tools/scene_compare.py, ralexandria:tests/test_scene_compare.py, ralexandria:docs/REQUIREMENTS.md, ralexandria:docs/adr/0009-one-shared-kit-for-scene-code.md, ralexandria:tools/scene_files.py]
reviewed: 2026-12-26T05:35Z
memory: []
---

## What it is
A Python command in [[ralexandria]] that proves a change to scene code did not change what a reader sees. An animated scene is a changing drawing with a caption line and sliders (see [[ralexandria-scene-pipeline]]). The command records, for every registered scene, the drawing and the caption in every state a reader can reach, once for the build before a change and once for the build after it, and then compares the two recordings character for character. It exists because refactoring scene code (moving shared parts into one module, splitting long files; see [[ralexandria-scene-kit]]) touches about 200 files, and nothing else shows that no scene changed. It was added on 2026-12-14 as requirement BD-5 (a requirement tag: a comment `REQ BD-5` in a test names the row of `docs/REQUIREMENTS.md` that the test checks).

## Architecture
### Context
person g: Giovanni or a Claude instance — records two builds and reads the result
system s: scene_compare.py — draws every scene in every state and compares two recordings
external b: Two builds of the front end — folders written by tools/build.sh, before and after a change | [[ralexandria-scene-pipeline]]
external c: Chrome — a browser, started headless (without a window)
external f: Static site files — index.html, scene-loader.js, style.css and place.js of the project, used as they are | [[ralexandria]]

g -runs-> s
s -reads the app.js and scene files of-> b
s -drives and reads the page in-> c
s -reads the page files from-> f
s -serves them to-> c

### Containers
person g: Giovanni or a Claude instance
container p: Plan — which scenes each entry shows, from tools/scene_files.py
container v: Local server — one made-up entry per scene file, with the static files and the build's files
container d: Page driver — a script run in the page that sets every slider and moment and copies the drawing
container r: Recorder — Chrome control over a pipe, writes the compressed recording file
container x: Diff — compares two recordings and prints each state that differs
store j: Recording files — OUT.json.gz, one per build

g -runs-> p
p -lists scenes for-> v
v -serves the page to-> d
d -returns states to-> r
r -writes-> j
j -is read by-> x
g -reads the result of-> x

## What it does
```
python3 -I tools/scene_compare.py record BUILD_DIR OUT.json.gz [STEP]
python3 -I tools/scene_compare.py diff BEFORE.json.gz AFTER.json.gz
```
`BUILD_DIR` is a folder written by `tools/build.sh BUILD_DIR` (it holds `app.js` and `scenes/<entry id>.js`). `OUT.json.gz` is a gzip-compressed file (gzip is a common compression format) holding JSON (JavaScript Object Notation, a text format for data). With any other arguments the command prints its help and stops.

**`record`.** For every registered scene it writes down two texts: the markup of the scene's stage (title, caption line and drawing) and the caption text. It does this for every state. A state is one combination of slider values at one moment of the loop. For a slider with whole-number choices it takes every choice; for a continuous slider, both ends and the middle. The moments are nine, from the start to the end of the loop in eight equal steps. With the optional `STEP` (seconds) it also takes every moment that far apart (the help text says 0.2 catches a label that fades in 0.1 s earlier or later). The state's name is `<entry>/<scene id> | <slider values> | t=<time>`. It prints one line per entry and, at the end, the number of scenes recorded against the number expected, the number of states and any errors. It exits with 1 when there are errors or when a registered scene was not recorded.

**`diff`.** It compares the two recordings state by state and prints each state that differs by one character or exists in only one recording (`differs: ...` or `only in before: ...`), and then a line such as `115 scenes, 45749 states compared, 0 differences`. It exits with 1 if there is any difference, otherwise 0. For a state whose drawing differs it prints the text around the first different character; a difference in the caption alone is named by its state but the printed excerpt is of the drawing.

Use: record at the old commit, record at the new commit, diff. On 2026-12-14 this was done for both steps of the scene-code restructuring, and the commit messages report 115 scenes, 45,749 states and 0 differences for step 2 (between commits `d5d6d1c` and `b811e02`); the message of step 1 says the same method was used (its count is not stated there).

## How it does it
The scenes to record come from `tools/scene_files.py` (the registry `frontend/src/Scenes.elm` and the `scene <id>` blocks of the entries in `content/`; since 2026-12-18 the `frames <id>` blocks too, see [[ralexandria-scene-protocol]]), so a scene that is registered and shown is always included. The command starts a small web server on a free local port. It serves the project's real `index.html`, `scene-loader.js`, `style.css` and `place.js` from `frontend/static/`, the `app.js` and `scenes/*.js` of `BUILD_DIR`, and made-up entry data: one entry per scene file, whose text holds one `scene <id>` block per scene. Then it starts `google-chrome --headless=new` (or `google-chrome-stable`, `chromium`, `chromium-browser`, or the program named in the environment variable `CHROME`) with a temporary profile and controls it through the Chrome DevTools protocol over a pipe, with the Python standard library only. For each entry it opens the page; a script added to the page's end waits for the scenes to load, then moves each scene's time scrubber and sliders through every state, waiting one animation frame after each change, and stores the markup and caption of each. The command polls the page until the script reports, for up to 20 minutes per entry.

Limits (from the code): it compares the stage markup and the caption text only, not the controls, the entry text or how the page looks on a phone. Only slider values and the time are varied. A scene that is not on the page after loading is listed as an error (`no scene <entry>/<id>`) and the command exits with 1.

## Where it sits in the pipeline
A proof step of changes to scene code, beside [[ralexandria-scene-shot]], which takes stills for a person to look at. The gate does not run the recording (the Python tests in the gate cover only the comparison logic and the rules of the recording). The command is part of the rule of ADR-0009 (architecture decision record 0009): a refactoring of scene code runs it before and after ([[ralexandria-scene-kit]]).

## Who receives its output
The person or instance that ran it, who reads the final line. The recordings are files kept by the person who made them; they are not committed.

## Notes
Verified on 2026-12-14 (real runs on `main` at `b811e02`): `python3 -I -B tools/scene_compare.py` without arguments prints the help text above, and the two tests of `tests/test_scene_compare.py` pass (`python3 -m unittest discover -s tests -p test_scene_compare.py`: 2 tests, OK). Those tests check `diff` (equal, changed drawing, changed caption, missing state) and the rules for slider values and moments in the page script; they do not start Chrome. NOT run for this page: `record` itself, so the 45,749-state result comes from the commit message of `b811e02` and not from a run here. The time one full recording takes is not stated in the sources.

Finding of the run of 2026-12-16/17 (told by the steering session, not reproduced here): a `record` over all scene files, with every entry served, ran longer than 25 minutes and was killed by its timeout twice, so the instances limited the recording to the scene file concerned. The sources of this page do not give the time of a full recording, so use the same limit when a change touches one scene file, and run the full recording only with a timeout far above 25 minutes. `tools/scene_compare.py` and `tools/scene_shot.py` did not change in this run (`git log` on `tools/` since `e519fcf` lists no commit; the last commit on `scene_compare.py` is `d5d6d1c` of 2026-12-14 and on `scene_shot.py` `3a6ea4b` of 2026-12-11, both before the `reviewed` time set on 2026-12-15).
