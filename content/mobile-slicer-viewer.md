---
id: mobile-slicer-viewer
title: Mobile Slicer viewer (three planes, gestures, window presets; step 23)
aliases: [viewer, ui/src/viewer, gl.js, MPR viewer of the phone app]
kind: module
project: mobile-slicer
status: active
location: home:dev/mobile-slicer/ui/src/viewer
fed_by: []
feeds: []
sources: [home:dev/mobile-slicer/DESIGN.md, home:dev/mobile-slicer/ui]
reviewed: 2026-12-02T05:15Z
---

## What it is
The screen of [[mobile-slicer]] that shows a loaded CT or MRI study as pictures. It is part of the web page of the app ([[mobile-slicer-ui]]): Rust with Leptos, compiled to WebAssembly (compact code that the phone's browser engine runs), plus one small JavaScript file, `ui/gl.js`, that talks to WebGL2 (the browser's graphics interface for the phone's GPU). That file is the only JavaScript of the app; it only passes numbers and bytes to the graphics card and decides nothing.

## What it does
- Loads the whole study once into a 3D texture on the GPU (a block of 16-bit values, one per voxel, a voxel being the 3D picture element). The study is fetched from the app in "range" requests of whole slices (about 16 MiB each); each slab is uploaded and thrown away, so a 1000-slice CT (about 505 MB) never sits in memory twice. A progress bar with Cancel is shown, and leaving the screen frees the texture and tells the app to close the volume.
- Shows the axial, coronal and sagittal planes with the letters at the edges (R/L/A/P/S/I), in radiological display, with the right aspect for the voxel size. Windowing (the grey mapping of width and centre) is done in the shader.
- Layout A: one big picture with tabs and a slice slider. Layout B: the main picture large with the other two small below (portrait) or all three side by side (landscape). Tapping a small picture makes it the main one.
- Gestures: one finger scrolls (finger up = next slice); two fingers pinch to zoom and pan; double tap resets that picture; a long press places the crosshair, which moves the slices of the other planes; the Window button turns a one-finger drag into window and level; the Crosshair button makes a drag move the crosshair.
- Toolbar: Window (with preset chips), Crosshair, Cine (automatic scrolling, 5 to 30 images per second), Invert, Reset, and the slot `viewer-export-slot`, which holds the Export button that opens the export flow of [[mobile-slicer-ui]] over the viewer.
- Presets: soft tissue, lung, bone and brain, plus Auto and Full range. The bone (400/1800) and brain (40/80) values are from memory and need Giovanni's review.
- Corner texts: plane, slice number, zoom, window values and, when the setting "Open all images anonymised" is off, the table position in millimetres. The viewer never receives names, ids or dates, so it cannot draw them.
- If the graphics context is lost (the system takes the GPU), a message appears and the image is loaded again when the context returns. Without WebGL2 the screen says so.

## How it does it
All decisions are plain Rust in `ui/src/viewer/*.rs` with tests that run on the laptop (`cargo test -p slicer-ui`): the upload plan (`plan`), layouts (`layout`), the gesture state machine (`gesture`), zoom and pan limits (`viewport`), presets and the shader's formula mirrored in Rust (`wl`), the maps from picture to voxel (`geom`, built on the core's plane geometry, which the core crate gained constructors for) and the whole model (`model`). Only `screen`, `frames`, `input`, `loader`, `toolbar`, `views`, `ctx` and `glapi` touch the browser. Rust gives the shader one affine map per picture (voxel = o + x*u + y*v), so the shader has no orientation logic.

Speed numbers (frame gaps while scrolling, plane-change time, load time) leave the page only through the `viewer_stat` command of the app, which writes `SLICER viewer_*` lines to the log; the page never uses the browser console.

For the export step (the app-side commands are described in [[mobile-slicer-export]]): `Model::export_context(anonymised)` returns the plane, slice, window, invert and anonymised flag; the Export button in the `viewer-export-slot` element passes it to the export flow, which also borrows the viewer's shader (`gl_snapshot` in `gl.js`) to draw the blackout preview.

Proven on the phone: on 2026-12-01 the signed APK (Android Package) was installed fresh on the Motorola edge 50 fusion and the viewer steps of `tools/release_run.sh --product` ran for real (run 7). Passed: load into the texture and axial in layout A (V01), one-finger scroll by adb swipe (V02), coronal and sagittal (V03), layout B in portrait and landscape (V04), window presets, drag and invert (V06), the crosshair (V07), the anonymised overlay (V08) and peak memory (V09). So the shader compiled and drew on the phone's GPU. Measured, quoted from the run: 466-slice CT 233 MB in 1828 ms; 1011-slice CT 506 MB in 3153 ms with a peak PSS of 739 MB; plane change 12.3 to 17.7 ms tap to drawn; frame gaps of an adb swipe median 8400 us (an adb swipe, not a finger). 60 fps and 100 ms are proposed targets and are not claimed met. Evidence: `docs/evidence/step23-20261201/`. Requirement rows MS-65, MS-66, MS-71 and MS-73 moved into REQUIREMENTS.md on it.

Proven later the same day on the product run of the old APK (`docs/evidence/step26b-20261201/`): the two-finger pinch with real touch events (V05: zoom 1.0x to 4.3x, 1.5x, 6.4x, pan keeps the zoom, double tap resets; MS-313) and the table position with Open all images anonymised off (V10: `I 116.5 mm` next to the slice number, put back on afterwards; MS-310, MS-212). Requirement rows MS-310 and MS-313 moved into REQUIREMENTS.md on that run.

Proven that evening on the signed APK (`docs/evidence/step26c-20261201/`, product run 37 of 37): on the 1011-slice CT (512 x 512, 506 MB texture, opened in 2.9 s) six adb swipes over the stack gave a worst median frame gap of 8.4 ms, which is the display's 120 Hz refresh (the target is at most 33.3 ms, 30 frames per second; MS-87), and the coronal, sagittal and axial plane changes took 12.5, 11.7 and 18.4 ms (the target is under 500 ms; MS-88). Peak memory while loading was 713 MB. The swipes come from adb, not a finger, so the number says the page keeps up with the screen, not how a hand feels it. Step V09 of the release run fails when either target is missed.

Binding targets (2026-12-02, main 8ce7252): Giovanni made MS-92 (scroll at 60 frames per second or better on the 1011-slice CT: worst swipe median frame gap at most 16700 us) and MS-93 (MPR plane change under 100 ms) requirements; release-run step V09 fails above those limits. Measured on the signed APK, product run 38 of 38 (`docs/evidence/step27c-20261202/`): median frame gap 8.4 ms, plane change 12.2 to 20.9 ms. The scroll is driven by adb swipes, not a finger (issue #11 stays open). The app follows the system auto-rotate setting and never sets an orientation; the run script that rotates the phone for landscape checks now puts `accelerometer_rotation` and `user_rotation` back exactly as read, also when a run is stopped early.

Memory limit and slice range (2026-12-02): the app decides before reading a series whether its volume fits: limit = 75 percent of free memory (`MemAvailable`) minus 210 MiB, kept between 64 and 576 MiB (576 MiB when free memory is unknown); the logic is in `core/src/open_limit` and unit tested. The 210 MiB comes from the 1011-slice CT (506 MiB volume, peak 713 to 761 MB while loading); the 576 MiB ceiling is a chosen bound above the 529 MiB volume of the 1059-slice CT that opened fine, not a measured failure point. Above the limit the viewer is only reached through a slice range (first and last slice), and only that part is loaded and exported. On the phone: open time of the 466-slice CT 1.9 s (MS-89), peak memory 149 percent of the volume (MS-91, limit 160), scroll median frame gap 8.4 ms with adb swipes (MS-92, proposed, not binding), plane change 15.8 to 17.9 ms (MS-93, proposed). Not proven: the free-memory branch of the limit on the phone (it had 3.6 GB free), a finger-driven scroll rate, the graphics chip's own 3D texture limit above 1059 slices.

Not proven on the phone: WebGL output against the Rust reference (MS-74), MR, X-ray and ultrasound sets drawn with the right markers, ultrasound cine and the X-ray and ultrasound layout rules (MS-70, MS-72), finger scrolling feel, the memory warning and slice-range loading for a study above the memory limit (none was run).

## Where it sits in the pipeline
Opened by [[mobile-slicer-ui]] after a series has been loaded by the app shell; reads the volume from the app's `vol` address. Built by [[claude-code]] at Giovanni's request.

## Who receives its output
The person using the phone; the export step (a later plan step) through `ExportContext`.

Proven on the phone on 2026-12-02 for a PET series, a folder opened through its DICOMDIR, and cine (evidence `docs/evidence/modalities-20261202/` of the project; steps M01 to M03 in `tools/release_run_modalities.sh`, run on a fresh install of the signed APK together with the first-start, grant and scan steps, all 12 steps passed; a partial run, not the full release run). M01 opened the real public PET set `pt-cptac-lscc-83` (83 slices, every slice with its own rescale values, MS-315): the viewer showed a plausible PET slice and three swipes moved from slice 42 to 83. M02 opened `pet-dicomdir-83`, the same PET files re-laid out by `tools/testdata/make_dicomdir.py` as `DICOM/IMG00001` and so on with no `.dcm` extension plus a DICOMDIR, so only the DICOMDIR can have named them; it listed the series and loaded 83 slices (MS-63, MS-11). M03 played the multi-frame ultrasound (227 frames) through cine: the slice moved from 114 to 185, the picture changed by 26 percent of its pixels between two screen captures, Pause stopped it, and the speed button went from 10/s to 20/s (MS-70). While the cine plays the phone's user interface (UI) tree cannot be dumped (the dump tool leaves the old file when the screen keeps changing), so the step reads nothing from it during play: it taps at positions found beforehand and compares two raw screen captures. Not proven: the real frame rate of cine, and opening a single file, a folder without DICOMDIR or a ZIP in full.
