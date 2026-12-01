---
id: mobile-slicer-ui
title: Mobile Slicer UI (screens, acknowledgement, study browser; steps 21 and 22)
aliases: [ui crate, Leptos front end of Mobile Slicer, acknowledgement screen, study browser]
kind: module
project: mobile-slicer
status: active
location: home:dev/mobile-slicer/ui
fed_by: []
feeds: []
sources: [home:dev/mobile-slicer/DESIGN.md, home:dev/mobile-slicer/ui, home:dev/mobile-slicer/docs/adr/0012-product-ui-built-by-trunk-old-harness-is-a-build-flag.md]
reviewed: 2026-12-01T05:25Z
---

## What it is
The web page that [[mobile-slicer]] shows inside its Android app. It is written in Rust with Leptos (a Rust library for web pages), compiled to WebAssembly (a compact code format that browsers run) and built by a tool called trunk into the folder `ui/dist`, which the app packs into the installable file (the APK, Android Package). There is no TypeScript and no JavaScript of our own: the few things a page needs from the browser (history entries, events, local storage) go through Rust bindings.

## What it does
It is the whole visible app up to the viewer, which is a later step. Screens:
- **Acknowledgement.** The first thing after a fresh install: the sentence "This app is for teaching, training and case discussion; not for diagnosis or treatment decisions", the note that no patient data leaves the phone unless the user shares an export, and one button, "I understand and agree". The agreed version number is saved in the app's settings. The screen comes back only when the text version in the code is raised.
- **First start.** Explains and starts the system folder picker; "Skip for now" is allowed.
- **Browser.** Lists the granted folders (add and forget), and what the scan found: description, modality, image count, date and path, a spinner with "Scanning folder 2 of 3", a note for places that could not be read, and a short help text when there is nothing yet.
- **Series list.** After tapping a study: its studies and series. Tapping a series loads it with a progress bar, the seconds so far and a Cancel button; failures are shown in plain English chosen by the error code.
- **Viewer placeholder.** "Viewer: next step", with the numbers the viewer will receive (`ViewerInput`: the whole volume description, the volume address, whether anonymised, the default layout).
- **Settings.** For now only "Open all images anonymised", on by default. When on, lists show "Study 1" and "Series 1" instead of the descriptions, and hide dates. Descriptions are free text that someone typed and can contain a patient's name, so they can leak; folder and file names are shown as they are.

Android's back gesture steps back through these screens (every screen is a browser history entry); leaving the viewer closes the volume in the app. A "view" or "share" intent from another app is read at start and while running, kept until the acknowledgement is agreed to, then opened and shown as the series list.

## How it does it
All logic (which screen, which message, whether an answer is stale, masking, the version gate) is plain Rust in `ui/src` with tests that run on the laptop (`cargo test -p slicer-ui`, part of the quality gate). Only `ui/src/app` (the views) is compiled for the browser alone. Every command of the app shell goes through one function in `ui/src/api.rs`; errors arrive as a code and a message; nothing is ever written to the console. Contract tests serialise the shell's own answer types and read them back with the page's types, so a renamed field fails a test on the laptop. Build: `tools/build_release_apk.sh` runs trunk and then the APK build; `--harness` builds the old debug page used by steps 06 to 20 of the release run (ADR-0012, architecture decision record).

Not proven: until the product release run on the Motorola (`tools/release_run.sh --product`) has been done and its output committed, nothing of this is proven on the phone, not the acknowledgement, the folder picker flow, the series list, Android back, the intent while running, or the landscape layout. On 2026-12-01 that run was blocked because another session's leftover `adb logcat` process kept the phone lock file.

## Where it sits in the pipeline
Inside [[mobile-slicer]], on top of the app shell, which answers its commands; the viewer step will replace the placeholder screen. Built by [[claude-code]] at Giovanni's request.

## Who receives its output
The person using the phone, and the viewer screen of [[mobile-slicer]] (through `ViewerInput`).
