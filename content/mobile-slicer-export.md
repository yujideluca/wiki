---
id: mobile-slicer-export
title: Mobile Slicer export backend (PNG, JPG, MP4, anonymised DICOM; step 24)
aliases: [export commands, export_images, export_dicom, export_mp4, Mp4Encoder, storage audit]
kind: module
project: mobile-slicer
status: active
location: home:dev/mobile-slicer/app/src/exports
fed_by: []
feeds: []
sources: [home:dev/mobile-slicer/docs/APP-COMMANDS.md, home:dev/mobile-slicer/DESIGN.md]
reviewed: 2026-12-04T22:03Z
---

## What it is
The part of [[mobile-slicer]] that writes the finished teaching material: PNG or JPG pictures of one slice or a range, a video (MP4) of the slices, and the anonymised DICOM files of a series. It is the app-side half of plan step 24; the export screen of [[mobile-slicer-ui]] (opened from the viewer, see [[mobile-slicer-viewer]]) is the three-step flow that calls these commands. Through those screens the same exports were proven on the phone on 2026-12-01 (release-run steps X01 to X03 in `tools/release_run_export_ui.sh`; a PNG range is written as one ZIP, `series-1-axial-png.zip`).

## What it does
- Five commands of the app shell: `export_images`, `export_dicom`, `export_mp4`, `cancel_export`, `clear_exports`. Each export request is one JSON (JavaScript Object Notation, a plain text data format) object; a wrong shape (unknown field, wrong type) is refused with the error code `invalid_argument` before anything is written.
- The person can black out areas by hand (rectangles in picture pixels). The blackening is applied to the pixels before they are encoded, so a burned-in name cannot survive in any format; for DICOM it is written into the stored pixel data of every slice (black means the lowest stored value, so it is not always zero).
- Destination: either the Android share sheet (the file is first put into a private cache folder of the app, then handed over) or a folder the person granted. The cache is emptied at app start, before the next export, after a failure or cancel, and by `clear_exports` (the page calls it after the share sheet).
- File names are neutral and made only from fixed words and numbers: `series-1-axial-001.png`, `series-1-axial-png.zip`, `series-1-dicom.zip`, `series-1-axial.mp4`. No patient text ever appears in a name or in the log.
- One export at a time; a second request is answered "Another export is still running". `cancel_export` stops between two images and removes what was made; the page then gets `invalid_argument` with the message "cancelled".
- Progress: the log line `SLICER export_progress k=<done> n=<total>` and a page event `export-progress`.
- Error code `mp4_unsupported` when the phone has no H.264 encoder.

## How it does it
Plain Rust in `app/src/exports/` (arguments, names, the ZIP writer, the run loop, the service with its one-at-a-time guard), tested on the laptop with fixtures that include a burned-in annotation. The Android layer (`app/src/android/export_cmds.rs`, `export_folder.rs`, `mp4_jni.rs`) adds the folder output and the share sheet. For the MP4 the encoder is Android's MediaCodec (the phone's built-in video encoder), driven by a 110-line Kotlin class `Mp4Encoder`; Rust finds the class once and sends the pictures through a named pipe (a one-way channel in the cache folder) with a start, poll and abort protocol (architecture decision record, ADR, number 0015). Since 2026-12-01 (MS-316) the class releases the codec, the muxer and the pipe in a `finally` block (code that runs whether the export succeeds, fails or is cancelled), so a failed export no longer keeps the phone's hardware encoder. Even picture sizes, bit rate from the picture size and frames per second from the chosen speed.

Memory of the anonymised DICOM export of a compressed file (MS-317, 2026-12-01): the reader now decodes one frame at a time, `anonymise_object_owned` moves the decoded samples into the result instead of copying them, and the source object is freed before the file is written (before, a compressed multi-frame file was in memory about four times). A new test on real data compares the exported colour JPEG ultrasound (a file compressed with the lossy JPEG method) with the dicom-rs decoder: same values, three samples per pixel (red, green, blue). It runs on the laptop only; peak memory on the phone was not measured, and what remains is GitHub issue #6 (the file is still built in memory; 8-bit data is written as 16-bit). Two export tests that searched the exported files for the text "0042" failed by chance about once in 250 runs, because the random new identifiers can contain it; they now search for "ID-0042".

A side finding of the phone run: the storage audit (the command that counts the files the app keeps in its private storage, used to prove that no study is written to disk) had been looking in a folder the app cannot read on Android, so it always printed 0. It now looks in the package folder, counts the share cache as `cache` and logs how many entries it saw (`seen`), so "0" can no longer mean "could not look" (requirement MS-264). On the phone it now shows a few app files, web-view cache files and other folders, so the settings step of the release run (written earlier, expecting 0 in `other`) has to be adjusted.

Proven on the real phone (Motorola edge 50 fusion, signed APK (Android Package) installed fresh, public CT of 466 slices): PNG and JPG with a blackout (rectangle exactly 0 in the PNG), MP4 with `ffprobe` showing H.264, 40 frames, 2.0 s and a decoded frame with the blackout, anonymised DICOM ZIP re-read by the core (466 files, no identifying attribute, one study, rectangle black in every slice), cancel leaving nothing, share cache 1 file then 0 after `clear_exports`, a misspelt field refused. Evidence: `docs/evidence/step24-20261201/`. Not proven: the `mp4_unsupported` path on a phone without an encoder, a failing encoder (no phone step drives one; GitHub issue #5, the requirement stays in the backlog), and the share sheet handing the file to a receiving app (the sheet opened and was closed). The harness run repeated the PNG, JPG, MP4, DICOM and cancel steps in the final run of 2026-12-01 with no failure (evidence `docs/evidence/step26b-20261201/`); after the MS-315 to MS-317 fixes a new export run on freshly installed signed APKs passed 12 of 12 steps, with the normal and the cancelled MP4 export (evidence `docs/evidence/review-20261201/`); the export screens' own checks of the Share button, the Add a folder button and the layout are not proven (see [[mobile-slicer-ui]]).

## Where it sits in the pipeline
Reads the open volume and series from the session of [[mobile-slicer]]; built on the core exporters (anonymiser, blackening, PNG/JPG/DICOM writers). Run on the phone by `tools/release_run.sh --export`. Built by [[claude-code]] at Giovanni's request.

## Who receives its output
The person using the phone (files in a granted folder or the share sheet) through the export screens of the app ([[mobile-slicer-ui]]), which show the progress, the result and a plain sentence for each error code (for example `mp4_unsupported`: this phone cannot make videos).

Short consecutive CT through the screens (2026-12-04, release-run step X06, requirement MS-422, run `testdata-out/20261204T211022Z`): the owner had reported that the export buttons did not work, with a zip of scattered slices. The test data builder now makes `zips/ct40.zip` (`tools/testdata/make_zips.py`, MS-421): 40 consecutive slices of the public pancreas CT sorted by position, 0.5 mm apart, never committed. Opened from the list, every export button worked on the signed APK: PNG of the shown slice, JPG, MP4 of slices 5 to 24 (H.264, 20 frames by `ffprobe`), the anonymised DICOM (a zip of 40 DICOM files) and a PNG with a dragged black box (the box exactly 0), each ending on the "exported" line with a file that was not empty. So the report is not reproduced by a zip of consecutive slices; it needs the owner's scattered-slice zip to look into. Step X05 now forgets the grant of the export-target folder in Settings before it deletes the folder, so the app never lists a dead folder (MS-420).

