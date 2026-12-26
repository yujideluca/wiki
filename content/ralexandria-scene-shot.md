---
id: ralexandria-scene-shot
title: scene_shot.py (stills of an animated scene)
aliases: [scene_shot, tools/scene_shot.py, scene stills]
kind: program
project: ralexandria
status: active
location: ralexandria:tools/scene_shot.py
fed_by: []
feeds: []
sources: [ralexandria:tools/scene_shot.py, ralexandria:docs/SCENE-BUILD-BRIEF.md, ralexandria:frontend/static/style.css, ralexandria:tools/review.py, ralexandria:docs/REQUIREMENTS.md, ralexandria:docs/adr/0008-load-the-scenes-of-an-entry-on-demand.md, ralexandria:docs/SCENE-PROTOCOL.md, ralexandria:frontend/src/Frames.elm]
reviewed: 2026-12-26T07:37Z
memory: []
---

## What it is
A Python command in [[ralexandria]] that takes still pictures (PNG files) of one animated scene from the running site, at moments and slider values you choose. It exists because a scene is a drawing that changes with time: to see whether a label covers something at second 4 with the slider at its second choice, someone has to look at that exact moment. The tool does not judge the pictures. Its own description says to look at the files, because the tool proves nothing by itself. It is part of the proof step in [[ralexandria-scene-pipeline]]. Since 2026-12-06 the reviewers of the scene review may run it too: it is among the fixed commands that the review tool `tools/review.py` allows its reviewer instances (requirement RV-3), so a reviewer can take stills of a scene and look at them without being able to edit any file.

## Architecture
### Context
person g: Giovanni or a build instance — runs the command and looks at the pictures
system s: scene_shot.py — opens the site, moves the scene to a time, saves a picture
external w: Running Ralexandria site — serves the entry page, by default on 127.0.0.1 port 4200 | [[ralexandria]]
external c: Chrome — a browser, headless on the laptop or on the phone
external b: Private build folder — an optional newer build of the front end (app.js and scene files) | [[ralexandria-scene-pipeline]]

g -runs-> s
s -opens the entry page of-> w
s -drives and photographs the page in-> c
s -substitutes the private build into-> c
b -is served in place of the site's file to-> s

### Containers
person g: Giovanni or a build instance
container a: Argument reader — entry, scene id, times, sliders, width, output folder
container d: Chrome driver — talks to Chrome through its DevTools remote-control socket
container k: Picture writer — clips the scene box and saves one PNG per time
store o: Output folder — the PNG files (default data/scene-shots)

g -gives arguments to-> a
a -configures-> d
d -captures-> k
k -writes-> o
g -looks at-> o

## What it does
```
python3 -I tools/scene_shot.py ENTRY SCENE_ID --times 0,2,4.5 [--param 1=2] [--width 390] [--out DIR] [--build DIR] [--reduced] [--site URL]
python3 -I tools/scene_shot.py ENTRY SCENE_ID --frames [--width 390] [--out DIR] [--build DIR] [--content FILE]
```
It opens `http://127.0.0.1:4200/entry/ENTRY` (the site must already run; `--site` names another address), waits for the scene box with that id, sets the sliders, moves the time scrubber to each time and writes one picture of the whole scene box (title, caption line and drawing, not the controls) per time. It prints each file name, the slider labels and the caption shown at that time. File names are `SCENE_ID-wWIDTH[-pN_V]-tTIME.png`.

Options: `--times` is a comma list of times (default 0); `--param N=VALUE` sets the scene's N-th own slider (counted from 1; the speed slider is not counted) and can be repeated; `--width` is the window width (390 is a phone, 1200 a wide screen, default 390); `--scale` is the device pixel ratio (default 2, for sharper stills); `--out` is the output folder (default `data/scene-shots`); `--build DIR` shows your own build of the front end in place of the one the site serves, so a scene can be checked before it is merged: DIR is the folder written by `tools/build.sh DIR`, and the tool answers the requests for `app.js` and for the scene files (`/scenes/<entry id>.js`) from it, and answers 404 for a file DIR does not have (this replaces the old `--app FILE`, which swapped `app.js` alone; since ADR-0008, an architecture decision record in `docs/adr/` of the project, the scenes are no longer in `app.js`); `--reduced` asks the browser for less motion (the setting "prefers-reduced-motion"), so a scene starts paused at its still pose, and adds `-reduced` to the file names; `--site URL` opens that site instead of `http://127.0.0.1:4200` (for a server on another port); the time `start` in `--times` takes the scene as the page shows it, without moving the time slider (with `--reduced` that is the still pose); `--port PORT` uses a browser that already runs instead of starting one.

Stills without words, for the silent test of [[ralexandria-scene-protocol]] (two Claude instances that know nothing of the scene say what it shows): `--times` takes comma-separated times, and each picture still holds the caption. The stills of the entry `radiograph-1` were taken at `--width 390` (720 by 657 pixels) and the top 222 pixels, the caption area, were cut off afterwards; a cut of 196 pixels left fragments of the captions (2026-12-25/26).

Added on 2026-12-18 (commit 957503e, requirement RX-277 of the frames block, see [[ralexandria-scene-protocol]]):
- `--frames` photographs the entry's `frames SCENE_ID` block (still pictures of the registered scene, shown at once without motion or controls) in place of the scene itself. The tool waits for the block on the page, then writes one PNG of the whole block, every picture with its caption and the note, named `SCENE_ID-frames-wWIDTH.png` (`SCENE_ID-frames-phoneWIDTH.png` with `--port`), and prints the captions and the note. `--times` and `--param` do not apply to it. If the page holds no such block it stops with "no frames block of <id> on the page of <entry>" and the line the page shows in its place; if the page shows a fault line for the block (a rule of RX-277 broken) it stops with that line. Without `--port` it makes the window tall enough for the whole block.
- `--content FILE` takes the entry's text from FILE (an entry file of `content/`, for example one in a worktree) in place of the site's copy, by answering the page's request for `/api/entries/ENTRY` with the file's title and body. A block can be seen before the site serves it. It is read with `--frames` or without.
- `--build DIR` now also serves this checkout's `frontend/static/scene-loader.js` and `frontend/static/style.css` (the page's script that places a scene and its style sheet), because they belong to the same front end as the build in DIR; before, only `app.js` and the scene files came from the build.

## How it does it
Without `--port` it starts `google-chrome --headless=new` (Chrome without a window) with a temporary profile and a remote-debugging port, then controls it through the Chrome DevTools protocol (a message channel over a WebSocket, using the Python `websockets` package). It sets the window size, scale and mobile mode from `--width`, and with `--build` it intercepts the requests for `app.js` and for `/scenes/...` and answers them from the given folder.

With `--port` it connects to a Chrome that is already running, takes its tab that shows the site (`--site`, by default on port 4200) and uses that tab's own width; file names then say `phone` and the width. The command text in the help explains how to reach Chrome on the phone: `adb reverse tcp:4200 tcp:4200` (adb, the Android Debug Bridge, forwards the phone's port 4200 to the laptop's server) and `adb forward tcp:9222 localabstract:chrome_devtools_remote`. The last commit of 2026-12-06 (`ac2fc3f`) added this mode and used it for seven stills on the Motorola phone (stage at 320 px, text 10 px, nothing covered or cut off in those seven, as the commit message says).

**Without `--build` the tool shows the build that the running site serves** (`frontend/static/app.js` and the scene files in `frontend/static/scenes/`, made by `tools/build.sh`). If a scene was merged and the front end was not rebuilt and the site not restarted (`systemctl --user restart ralexandria`), the page does not hold the scene and the tool stops with "no scene <id> on the page"; since ADR-0008 it adds the line the page shows in the scene's place (for example the loading or failure line) in brackets. This happened in the scene review of `bone-scintigraphy-1` on 2026-12-07 (UTC): the reviewers got no stills, and the repair instances used `--app` (the option of that time, now `--build`) with their own builds. So after a scene merge, rebuild and restart before a review, or pass `--build` with a fresh build folder; the rule is in [[ralexandria-scene-pipeline]]. Since requirement RV-22 (commit 2bbbab3, 2026-12-07) the review tool `tools/review.py` checks this itself, without a model, before it starts a scene review: it stops with exit code 2 if a scene's id is missing from the entry's scene file `frontend/static/scenes/<entry>.js` (before ADR-0008, 2026-12-11: from `frontend/static/app.js`) or if that file is older than the newest file under `frontend/src/`, and names the repair (`tools/build.sh`, then restart the site).

Scene time is set through the page's time scrubber, so the scene's drawing for that moment is the one that appears; the page's own scene rules (it does not advance while off screen) are not changed.

## Where it sits in the pipeline
Used in the proof step of [[ralexandria-scene-pipeline]], after the scene code is built and before it is committed. Also used in the reviews of scenes (K6 of the scene questions asks for the stills as a learner sees them). It reads the site that [[ralexandria]] serves. A change that must leave every scene unchanged (moving shared parts into the kit, splitting modules) is proved with [[ralexandria-scene-compare]], which compares markup and captions and takes no stills; this tool is for looking.

## Who receives its output
The person or Claude instance that looks at the PNG files: the build instance, and the reviewer instance of a review of the scene (the one review of an entry or a scene review, see [[ralexandria-scene-pipeline]]). Nothing else reads them, and they are not committed.

## Notes
A scene that is not yet on the running site (2026-12-13): the tool takes the entry page from the site it opens, so a scene whose `scene` block exists only in a build worktree does not show on `127.0.0.1:4200`. The six build instances of 2026-12-13 each started a second copy of the server from their worktree on another port (the server reads the environment variables `RALEXANDRIA_PORT` and `RALEXANDRIA_CONTENT`, `server/config/runtime.exs`), passed its address with `--site` together with `--build`, and stopped that copy by its process id afterwards. This was reported by those instances and not repeated by the steering session.

Verified on 2026-12-13 (real run against the running site at main 61bb0e2): `python3 -I tools/scene_shot.py lunate-1 lunate-ultrasound-probe --times 6,14,21.5 --width 390` and the same with `--param 1=2 --times 21.5` wrote four pictures and printed the caption of each; two of them were opened and looked at. `tools/scene_shot.py` itself did not change on that day.

Verified this session (2026-12-11): `python3 -I tools/scene_shot.py --help` runs and prints the options `--build`, `--reduced` and `--site` described above, and the option text was compared with the source of `main` at 7a85c71. A full picture-taking run was not repeated for this page. The exact option defaults are read from the source.

Verified on 2026-12-18 (real run against the running site, `main` at e9f1c07): `python3 -I tools/scene_shot.py spinal-canal canal-posture-width --frames --width 390` wrote `canal-posture-width-frames-w390.png` and printed three numbered captions and the note. The PNG itself was not opened. `--content` and `--frames` with `--build` were not run; their description comes from the source diff of 957503e and the `--help` text, which was run the same day.
