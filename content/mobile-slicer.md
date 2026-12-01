---
id: mobile-slicer
title: Mobile Slicer (Android medical image viewer)
aliases: [Mobile Slicer, mobile-slicer-spike, phone DICOM viewer]
kind: project
project: none
status: active
location: home:dev/mobile-slicer-spike
fed_by: [giovanni, claude-code]
feeds: [phone]
sources: [home:dev/mobile-slicer-spike/REPORT.md, home:dev/ideas/mobile-slicer-design.md, home:dev/ideas/mobile-slicer.md]
reviewed: 2026-12-01T04:31Z
---

## What it is
Mobile Slicer is the working name of a free Android app, planned by Giovanni for his own use and as a project for his CV, that lets a doctor open a radiological study from the phone's own storage, look at it, and export it without patient data. "Closed source" means the program code is not published. The name is a working title: the final name must not contain "Slicer", which belongs to the existing program 3D Slicer.

Three terms first. A **DICOM** file ([Digital Imaging and Communications in Medicine](https://en.wikipedia.org/wiki/DICOM)) is the standard file format for medical images; its header also carries patient data. A **CT** (computed tomography) study is a stack of hundreds of cross-section pictures, called slices. **MPR** (multiplanar reconstruction) means looking at that same stack in three directions: axial (the slices as taken, from top to bottom), coronal (front to back) and sagittal (side to side).

Version 1.0 is meant to do this: open a single file, a folder, a folder with a DICOM index file (DICOMDIR) or a ZIP archive; scroll through the slices; set the window (brightness and contrast for a tissue type, such as lung or bone); show MPR; and export as anonymised DICOM (the Basic Profile of the DICOM standard, with new identifiers), PNG or JPG pictures, or an MP4 video of the slices. Before an export the user can black out burned-in text by hand. Export goes to other apps through the Android share menu or into a folder. Everything is processed on the phone; nothing leaves it unless the user shares an export. The first screen is an acknowledgement that the app is for teaching, training and case discussion and not for diagnosis or treatment decisions. The reason for that wording: software meant for diagnosis counts as a medical device under the European Medical Device Regulation, the largest risk the idea file lists. Later versions (not 1.0) add segmentation (1.1) and download from a hospital image archive (1.2); an iPhone version as a single downloadable web page file would follow Android.

Status on 2026-12-01. Giovanni approved the design on 2026-11-30. Phase 0, a throwaway test program called the spike, finished on 2026-12-01 and its report exists. Phase 1 (create the real repository) waits until Giovanni has read the report. No repository for the real app exists yet: the planned folder is `~/dev/mobile-slicer` and a private GitHub repository. The spike lives in `~/dev/mobile-slicer-spike`, outside any repository, and is meant to be thrown away. The design and the idea file (decisions F1 to F33 and B1 to B10) are in `~/dev/ideas/`.

Update 2026-12-01 (night): the repository `~/dev/mobile-slicer` now exists and its image core has started. Plan steps 14 and 15, reading and decoding of DICOM files, folders, DICOMDIR and ZIP, are written and tested; see [[mobile-slicer-dicom-reader]]. Nothing of it was run on the phone yet.

Update 2026-12-01 (night, later): plan step 20, the app shell, is written and was run on the phone as a signed release build, an APK (Android Package, the installable file of an Android app), (branch `worktree-agent-afbbffc5b9c9f50dc` in `~/dev/mobile-slicer`, not yet merged). The `app` crate now holds the commands the screen will call: grant a folder through the system picker (the top of the storage and the Download folder are refused), list and forget grants, scan the granted folders, open a study, series, ZIP, DICOMDIR or single file into one volume, serve that volume once to the web view in byte ranges, settings kept as a small JSON (JavaScript Object Notation, a plain text data format) file, and generic Share and Save to folder commands. Files from "Open with" and share intents arrive both at start and while the app runs. Everything is read through file descriptors of content addresses, so a ZIP is read in place and never extracted. Real run on the Motorola (fresh install of the signed release APK, `tools/release_run.sh`): 21 steps passed and none failed. Opening a CT has two parts. Building the volume took about 2.2 s for the 466-slice CT, about 4.8 s for the 1059-slice CT and about 4.3 s for a 1011-slice CT, but listing the files first (reading each header through the phone's file access) took about 12 s, 34 s and 31 s, so the plan's target of 10 s for a 500-slice CT is not met yet and is recorded as open work; the app's memory stayed near the size of the volume (about 600 MB resident for the 529 MB volume, no second copy) and fell back to about 100 MB after closing it. The only Kotlin of ours is `MainActivity.kt`, 69 lines. There is still no screen: a plain test page stands in until plan step 21. Not run by a script: SEND_MULTIPLE and the real EXTRA_STREAM path of sharing, sharing to real apps, and a folder with a valid DICOMDIR (none in the public test sets). Details: `docs/APP-COMMANDS.md`, `docs/BUILD-ANDROID.md` and `docs/evidence/step20-release-run-20261201/` in the repository.

Dates in the plan: a closed test on Google Play (12 testers for 14 days) from 2027-01-31, public release by 2027-02-28. The release date may slip if Google's identity check for a new personal developer account takes long; the account does not exist yet.

## Flow
trigger t1: Giovanni approves the design (2026-11-30) | [[giovanni]]
step s1: Phase 0 spike on the phone: rendering, video export, folder access, policy check (done 2026-12-01) | [[phone]]
decide d1: Does Giovanni accept the spike report?
step s2: Phase 1: create the repository, record decisions, write requirements and the quality gate | [[project-template]]
step s3: Phase 2: the image core in Rust, tests first
step s4: Phase 3: the Android shell and the screens
step s5: Phase 4: full test on the real phone, store texts, closed test, release
product p1: A free Android viewer on Google Play
product p2: Design questions sent back to Giovanni

t1 -> s1
s1 -> d1
d1 -yes-> s2
d1 -no-> p2
s2 -> s3
s3 -> s4
s4 -> s5
s5 -> p1

## What it does
Nothing of the app exists yet except the spike. This section says what the spike showed. All numbers come from `REPORT.md` in the spike folder: real runs on Giovanni's [[phone]] (Motorola edge 50 fusion, Android 16, Adreno 710 graphics chip) with optimised release builds, unless the report marks them otherwise. The test data is a public, anonymised CT from the Pancreas-CT collection of The Cancer Imaging Archive (TCIA), licence CC BY 3.0 (credit required), 466 slices of 512 by 512 pixels, about 233 MB when uncompressed.

### Is there already a free viewer that does the job?
Kitware's VolView (a web viewer) runs in Chrome on the phone and shows the CT in four small panes. It has no anonymised export, no MP4 export, no folder scan and no "Open with". So it does not cover the core case and the plan continued. Whether its scrolling is smooth was not proven: only the browser's frame timing was measured.

### Decisions the spike settled
- **Stack.** The image code is written in Rust (a programming language), the Android shell is Tauri 2 (a framework that wraps a web page and Rust code into an Android app) and the screens are written in Leptos (a Rust library that compiles to WebAssembly, a code format that runs inside a web view). A WebView is the web page window an Android app can embed. The spike ran this stack on the phone: a button called native Rust code and got a reply. Why: Giovanni chose Rust for everything (B1, B2 in the idea file), and the same core can later be compiled for WebAssembly to serve the iPhone page. Versions used: Rust 1.100.0, Tauri 2.13, Leptos 0.8.23 (Tauri 3 was only an early alpha and Leptos 0.9 only a release candidate).
- **Folder access.** The app uses the Android Storage Access Framework (SAF): the system folder picker, which needs no permission and no declaration. The picker refuses the storage root ("Can't use this folder"); the folder `Documents/ct` was accepted. The grant survived a force-stop and restart. Scanning the granted folder through content URIs (addresses of the form Android uses instead of file paths) took 387 ms. Opening one file through "Open with" or the share sheet works without any folder grant: the app appeared in both lists and Rust read the file through its content URI.
- **Loading.** Opening all 466 slices took 1.8 to 2.0 s in the release build (5.2 s in the first debug build). The target was 10 s for 500 slices.
- **Rendering path: WebGL2.** Two ways of putting pixels on screen were measured. Path A: Rust cuts one slice, converts it to colours and sends it to the web page for each frame (over Tauri's message channel, called IPC): 37 to 92 frames per second (fps) depending on how much work Rust does per pixel. Path B: WebGL2 (the web page's graphics interface for the phone's graphics chip, GPU): the whole volume is uploaded once into a 3D texture (a block of values stored on the GPU) and the window and the three MPR planes are computed in a small GPU program called a shader. Path B needs 2 to 3 ms per frame (axial 2.1 ms, coronal 2.3 ms, sagittal 3.1 ms); scrolling one slice per display frame reached 82 fps, limited by the screen and not by drawing. The one-time cost is 1.1 s to hand the 233 MB volume to the web view and 0.36 s to upload it. Changing the MPR plane is below one frame (3 ms). The targets (30 fps scrolling, plane change under 0.5 s) are met with a wide margin. Choice: WebGL2 for display, Rust for loading, anonymising and export. The report suggests raising the targets to 60 fps and a plane change under 100 ms once a 1000-slice case has been run.
- **MP4 export: Android MediaCodec.** MediaCodec is Android's built-in video encoder. It encodes H.264 (a common video format) on the phone's hardware encoder, driven from a small Kotlin class (Kotlin is the language Android apps are normally written in). Rust sends the frames through a named pipe (a one-way channel between two programs on the same device). 466 frames of 512 by 512 took about 3 s (153 to 168 fps) and gave a 1.83 MB file. At 1024 by 1024 it took about 9 s, limited by the single-threaded picture enlargement in Rust, not by the encoder. Both files were checked on the phone and with `ffprobe` (a tool that reads video files) on the laptop: H.264, 30 fps, 466 frames, and a decoded frame is a correct CT slice. Why this route: no video encoder code and no patent-encumbered library in the app (the report judged the open-source H.264 encoder openh264 to carry patent cover only for Cisco's own build, and AV1 encoding with rav1e to be slow on phones).
- **Kotlin glue.** Some Android features cannot be reached from Rust alone, so a thin layer of Kotlin is unavoidable: the main-activity class (receives "Open with" and share intents, about 54 lines including about 25 lines of manifest filters), `Mp4Export.kt` (102 lines), about 70 lines of Rust for frame export and sharing, and about 20 lines of JavaScript. The folder-picker plugin (tauri-plugin-android-fs 31.0.1) brings its own Kotlin, which is a dependency and not part of the app's own code. Giovanni's rule (design section 8b): Kotlin only as glue, no app logic, each piece listed in a decision record. Sharing a finished file out also worked as far as the system share sheet opened; it was cancelled and nothing was sent.
- **Decoder coverage (compressed DICOM).** A DICOM file can store its pixels compressed in several ways, called transfer syntaxes. With the dicom-rs libraries (version 0.10): on the laptop, uncompressed, Deflated, RLE (run-length encoding), JPEG Baseline and JPEG Lossless decode, and the lossless ones are byte-identical to the uncompressed copies. JPEG-LS and JPEG 2000 decode only with extra C libraries. For Android, the release build passes for every feature set, so JPEG-LS and JPEG 2000 are available there. For WebAssembly (the later iPhone and browser build) only uncompressed, Deflated, RLE, JPEG Baseline and JPEG Lossless are available; JPEG Baseline differs by about one grey level from the native result. Not supported anywhere with this library version: 12-bit JPEG Extended and 32-bit RLE.
- **Google Play policy.** From the official pages (read 2026-11-30, which carry no "last updated" date): no blocker found. Folder access through SAF needs no permission or declaration, whereas the broad "all files" permission would be refused for a viewer. Every developer files the Health apps declaration, and a non-device health app needs a store-description disclaimer such as "not a medical device"; words such as diagnose, detect or screening are to be avoided (that list is the researcher's inference). A new personal account needs a government ID, a real-device check and the closed test (12 testers, 14 days); a public privacy policy page and the Data safety form are mandatory. A donation link inside the app is not allowed; Ko-fi or Buy Me a Coffee may go on a website only. New in 2026: Android developer verification (package-name registration, enforced from 2026-09-30 in four countries and worldwide in 2027) and a trader declaration. Unconfirmed items are listed below.

### Not proven yet (copied from the spike report)
- Android decoding of compressed transfer syntaxes on the phone (built, not run).
- Coronal and sagittal pictures were timed but not looked at (orientation and flips).
- Memory with a 1000-slice CT: now measured for the shell (a 1011-slice CT, 505 MB, opened and served in slabs without a second copy); the page's own upload to the graphics chip is not built yet.
- Linear interpolation on the GPU (needs a float texture; precision choice open).
- Open with while the app runs, a ZIP opened through an intent and ZIP reading through content-URI descriptors are now proven by the step 20 run; SEND_MULTIPLE with several files is still not.
- wasm in a real browser or Safari; rayon on wasm.
- MP4: surface-input encoder route not tried; vendor differences of MediaCodec; Rust failing before the pipe opens leaves a Kotlin thread blocked (needs a timeout).
- Play policy items the researcher could not confirm: how long the ID review takes, the exact closed-test details, whether the health policy is aligned in the EU, whether donation rules are enforced in practice, whether Download subfolders can be picked on every device, and what the trader declaration asks of a free app.
- VolView smoothness was judged from requestAnimationFrame timing only.

(Short glossary of those lines: a transfer syntax is a compression method of DICOM pixel data; "wasm" is WebAssembly; rayon is a Rust library that spreads work over several processor cores; an ArrayBuffer is a block of raw memory inside the web page; SEND_MULTIPLE is the Android action for sharing several files at once; an intent is an Android message that asks an app to handle something; requestAnimationFrame is the browser's per-frame timer; "surface-input" is a way of feeding frames to the video encoder without copying them through memory.)

## How it does it
The planned app is a Cargo workspace (Cargo is Rust's build tool) in three parts: `core` (DICOM reading, grouping into series, building the 3D volume, MPR, windowing, the anonymiser, blackening, export; no screen code, so it compiles for Android and for WebAssembly), `app` (the Tauri shell: folder grants, folder scan, "Open with", share sheet, saving, settings) and `ui` (the Leptos screens). A series is a set of slices from one scan. The anonymised DICOM export is always written uncompressed, removes private tags, and gives new but consistent identifiers; no patient data is written to disk by the app, and files are read in place through the Android content addresses.

The plan has 31 steps in five phases. Phase 0 (spike, steps 1 to 7) is done. Phase 1 (repository and frame: a new repository from [[project-template]], decision records, requirements with IDs starting `MS-`, a quality gate, a release-run script) comes next. Phase 2 builds the core, Phase 3 the shell and screens, Phase 4 the full test run on the phone, the store material and the closed test. Claude builds overnight and Giovanni reviews each morning. A version counts as done only after the signed release build was installed fresh on the real phone and every function ran there with public anonymised test sets (rule F28 of the idea file); an automated real-device run through adb blocks the Play upload when it fails.

## Where it sits in the pipeline
It is a new project at the end of its design stage. It is built by [[claude-code]] for [[giovanni]], follows the golden path of [[project-template]] once the repository exists, and is tested on the [[phone]].

## Who receives its output
Giovanni first, who reviews each step on the phone. Later: doctors who install the app from Google Play for teaching and case discussion.
