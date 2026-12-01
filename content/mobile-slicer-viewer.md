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
reviewed: 2026-12-01T09:12Z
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

Not proven on the phone: on 2026-12-01 the phone lock was still held by an orphaned `adb logcat` process after waiting about 20 minutes, so the release run with the viewer steps (`tools/release_run_viewer.sh`, V01 to V10; signed APK (Android Package) built) was not run. The GLSL shader was never compiled on any GPU; WebGL, gestures, pinch, orientation on screen, speed and memory are unproven. Only the Rust parts are proven (laptop tests and the quality gate).

## Where it sits in the pipeline
Opened by [[mobile-slicer-ui]] after a series has been loaded by the app shell; reads the volume from the app's `vol` address. Built by [[claude-code]] at Giovanni's request.

## Who receives its output
The person using the phone; the export step (a later plan step) through `ExportContext`.
