---
id: mobile-slicer-update-hint
title: Mobile Slicer update hint (the store app learns of a newer version through the Google Play app)
aliases: [update hint, update_refresh, update_status, update_start, update_finish, PlayUpdate, in-app update, ADR-0020]
kind: module
project: mobile-slicer
status: active
location: home:dev/mobile-slicer/app/src/play_update.rs
fed_by: []
feeds: []
sources: [home:dev/mobile-slicer/docs/adr/0020-store-app-learns-of-updates-from-the-google-play-app.md, home:dev/mobile-slicer/docs/APP-COMMANDS.md, home:dev/mobile-slicer/app/src/play_update.rs, home:dev/mobile-slicer/ui/src/update.rs, home:dev/mobile-slicer/app/gen/android/app/src/main/java/io/github/yujideluca/gammadicomviewer/PlayUpdate.kt]
reviewed: 2026-12-20T12:47Z
---

## What it is
The update hint is the part of the store app "Gamma DICOM Viewer" ([[mobile-slicer]]) that recommends an update by itself when a newer version is on Google Play, the Android app store. Before it existed, nothing in the app said that a newer version was available: Google Play installs updates when it chooses, often days later. The hint was decided by Giovanni on 2026-12-07 and is written down in architecture decision record (ADR) 0020 of the repository (a short text that records one design decision and the options that were rejected).

The store app promises that it does not use the internet: it has no INTERNET permission, the Android setting that lets an app open network connections, so it cannot look up a version on a server. The hint therefore does not connect to anything. It asks the Google Play app that is already installed on the phone, using Google's in-app update library (`com.google.android.play:app-update`, version 2.1.0, pinned). Google Play does the lookup and the download with its own network access.

This replaces one sentence of ADR-0017, which said that the store app has no updater at all. The rest of ADR-0017 stands: the test app "Gamma Beta" keeps its own self-updater, which reads a public feed over the internet.

## What it does
- Asks Google Play whether a higher version of the app exists. This happens when the page starts and whenever the app comes back to the front.
- Shows Google Play's own dialog ("Update" or "No thanks") for a new version. The download then runs in the background while the app stays usable. Google calls this the flexible flow; the other kind, the immediate flow, would cover the whole app with a full-screen update, which is wrong for a viewer someone is working in, so it is not used (a source test refuses the word in the Kotlin code).
- Offers that dialog by itself only once per version (per versionCode, the whole number Android uses to order versions), and only on the Studies screen or the series list. It never appears over the viewer, an export, Settings, About or the privacy text; on those screens it waits.
- Keeps a section "Update" in Settings that exists only while there is something to say: "Update available" with the button Update (also after "No thanks"), "Downloading the update", or "Update ready" with the button Restart.
- When Google Play has finished the download, shows a bar "Update ready" with Restart. Since 2026-12-19 (issue 49, MS-587) the bar is a row of its own at the top of the page and covers nothing, and it has a second button, Later, that hides it until the next start of the app (laptop tests only, NOT run on the phone); until then it lay over any screen except the acknowledgement. Without a tap, Google Play installs the update the next time the app is not in use.
- The About text keeps "The app does not use the network." and adds one sentence: "To tell you about a newer version, the app asks the Google Play app on your phone; Google Play looks it up and downloads it." The privacy policy has a matching paragraph (dated 2026-12-07; the public page is not yet rendered again), and the licence list names Google's library with the terms its publisher states.

## How it does it
Kotlin does the platform work and Rust decides, as in the other parts of [[mobile-slicer]] (Kotlin is kept as thin glue, each piece listed in an ADR).
1. The Kotlin object `PlayUpdate.kt` (121 lines) calls the library to ask Google Play (`refresh`), to show the dialog (`start`) and to install a downloaded update (`finish`). It turns the library's numeric constants into words in one small JSON text (JSON, JavaScript Object Notation, a text format for data): `{ availability, version_code, install, flexible }`, or `{}` when Google Play gave no answer.
2. The main activity (the Android class that starts the app) hands this text to the page as `window.SlicerUpdate.facts()` and fires the window event `slicer-update` when it changes, the same way it does for "Open with" requests.
3. The page passes the text to the command `update_status`. The rules are plain Rust in `app/src/play_update.rs` (81 lines, tested on the laptop). They give one of four states: `none`, `available` (only for a newer version that may be downloaded in the background), `downloading`, or `ready`. A text the rules do not understand gives `none`. They also say whether the dialog is due: true only for a versionCode not offered before.
4. The page part is `ui/src/update.rs` (110 lines): which screen may show the dialog, the Settings section and the bar ([[mobile-slicer-ui]]). The shell stores the offered versionCode in the settings as `update_offered`; only the shell writes it.
5. The same code is in both channels, because it lives in the shared source folder. In Gamma Beta, which is not installed from Google Play, Google Play has nothing to say and the hint stays silent.

## Functions
Four new app commands (listed in `docs/APP-COMMANDS.md`, section "Update hint"):
- `update_refresh() -> bool`: asks Google Play again; returns at once, the answer arrives later as the event `slicer-update`.
- `update_status(facts) -> { state, prompt, version_code }`: the state and whether the dialog is due; `version_code` is the one on Google Play or `null`.
- `update_start(versionCode) -> bool`: shows Google Play's dialog and stores the versionCode as offered.
- `update_finish() -> bool`: installs the downloaded update; Google Play restarts the app.

## Where it sits in the pipeline
Part of [[mobile-slicer]], between the Google Play app on the phone and the screens of [[mobile-slicer-ui]]. Built by [[claude-code]] at Giovanni's request.

## Who receives its output
The person using the phone (the section "Update" and the bar "Update ready"), and the settings file, which keeps `update_offered`.

## Notes
### What is checked
- Requirements MS-476 to MS-479 are done: the glue and the library (MS-476), the judging of Google Play's answer in Rust (MS-477), the screens (MS-478) and the texts (MS-479). Each has a test; these run on the laptop.
- The build checks `tools/check_apk_channel.sh` (for the installable file) and `tools/check_aab.py` (for the App Bundle, the file format Google Play takes) still refuse a store build that has the INTERNET permission, REQUEST_INSTALL_PACKAGES or any permission besides the two it is allowed (AndroidX's own signature permission, and since 2026-12-08 Google Play's `com.android.vending.BILLING` for the optional purchase, ADR-0024, which is not part of the update hint), so a library update that brought a permission would stop the build. They now also require the class `PlayUpdate` in the code: Rust calls it by name, and the code shrinker would otherwise remove it unnoticed (`proguard-rules.pro` keeps it).
- Before the decision, the library and its three dependencies were found to declare no permission in their manifests (read from Google's Maven repository, the public store of Android libraries).

### What is not proven yet
- Proven by hand on the phone on 2026-12-08 (requirement MS-480; seen over adb, not by a release-run step): the library answers only for an app installed from Google Play while a higher versionCode is on its track, so the proof needed two releases. Closed-test release 6 was the first with the hint; Google approved release 7 (seen in the Play Console at about 01:05 UTC). On the Motorola the store app was version 6 from Google Play. Opening it showed Google Play's dialog "Update available" by itself on the Studies screen. After the dialog was closed with its X, the row "Update available" with the button Update stayed in Settings, and a restart of the app showed no second dialog. Update from that row, then a study opened: the bar "Update ready" lay over the open viewer and the study stayed open. Restart installed version 7 (installer `com.android.vending`, the Google Play app), and the app came back with the granted folder still granted. Not driven: "No thanks" as a button (this dialog has only X, Learn more and Update) and a download watched while a study scrolls (23 MB were ready within seconds). Seen on the way and left for Giovanni to decide (GitHub issue 49): the bar "Update ready" covers the viewer's Back button and the plane tabs until Restart is tapped.
- The Play Console's Data safety form (the questionnaire behind the "Data safety" box of a store listing) was changed on 2026-12-07, on Giovanni's decision, and sent for review with release 6: the app is declared to collect "App info and performance > Diagnostics" (not shared, encrypted in transit, required, purpose app functionality), because Google Play receives device metadata and the app's version for the check. The form has no type for exactly that data; choosing "Diagnostics" was Claude's mapping. Every answer is listed in `docs/store/data-safety.md` (last section).
- The public privacy page was regenerated and pushed with release 6 (`tools/render_privacy_page.py`, pages repository commit 7d48925) and serves the paragraph about the update check.
