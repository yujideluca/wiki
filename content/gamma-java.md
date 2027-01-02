---
id: gamma-java
title: Gamma Java (the medical image viewer rewritten in Java)
aliases: [Gamma Java, gamma-java]
kind: project
project: none
status: beta
location: home:dev/gamma-java
fed_by: [mobile-slicer]
sources: [home:dev/gamma-java/CLAUDE.md, home:dev/gamma-java/docs/2027-01-01-gamma-java-design.md, home:dev/gamma-java/docs/DIFFERENCES.md, home:dev/gamma-java/docs/REQUIREMENTS-MAP.md, home:dev/gamma-java/tools/check.sh]
reviewed: 2027-01-02T05:35Z
---

## What it is
Gamma Java is a second Android app that does the job of the Gamma DICOM Viewer, written again from the start in the programming language Java. The Gamma DICOM Viewer lets a person open a medical imaging study stored on the phone, look at it, and export it without patient data; its project is described on [[mobile-slicer]]. A **DICOM** file (Digital Imaging and Communications in Medicine) is the standard file format for medical images, and its header can name the patient. The app is for teaching, training and case discussion, not for diagnosis or treatment decisions.

The rewrite was decided on 2027-01-01. The current app closes on one tester's phone, a Samsung Galaxy S24+, when any picture is opened. The cause has not been found; the suspicion is the first calls to the phone's graphics system. The current app shows its screens in a **WebView** (a web page window inside an Android app), draws its pictures with **WebGL2** (the web page's way of using the graphics chip), and holds **native code** (code compiled directly for the phone's processor, here written in the programming language Rust). Gamma Java uses none of the three, so that whole path does not exist in it. This does not show that the crash is gone: Gamma Java has not run on that phone model.

Gamma Java is version 0.1.0-java. Its application id (the unique name by which Android tells apps apart) is `io.github.yujideluca.gammadicomviewer.java`, so it installs beside the current app. It runs on Android 7.0 and later; Android 7.0 offers level 24 of the application programming interface (API), the set of functions an app may call. The project exists only in one folder on Giovanni's laptop, with no remote repository and no app store. It replaces the current app only if it works better.

## Flow
trigger t1: The current app closes on a tester's phone (decided 2027-01-01) | [[mobile-slicer]]
step s1: Write the whole viewer again in Java, beside the current app | [[claude-code]], [[giovanni]]
step s2: Compare its results with those of the current app's image code on public test files
step s3: Run the signed release file on emulators (simulated phones on the laptop)
step s4: Send it to the tester (not done yet) | [[giovanni]]
decide d1: Does it work better than the current app?
product p1: It becomes the new version of the viewer
product p2: The current app stays the version in use

t1 -> s1
s1 -> s2
s2 -> s3
s3 -> s4
s4 -> d1
d1 -yes-> p1
d1 -no-> p2

## What it does
The goal is that every function of the current app works the same way for the person using it.

- **Open.** A study can be picked as a folder or a file, including a ZIP archive (many files packed into one). The app lists the studies and their series; a series is one set of pictures from one scan.
- **View.** The pictures are shown with window presets (ready settings of brightness and contrast for a kind of tissue), cine playback (the pictures run like a film) and, for a suitable stack of slices, three views. The three views cut the same stack from top to bottom, front to back and side to side; this is called multiplanar reconstruction (MPR).
- **Export.** PNG and JPG pictures, MP4 video, and anonymised DICOM (a copy with the patient data removed, following part PS3.15 of the DICOM standard), as single files or as a ZIP. The result goes to Android's share menu or into a folder the person picks. Areas of a picture can be blacked out first, for example text burned into the image.

The app asks Android for no permission, has no network access and ships no outside program library. Some things of the current app are left out on purpose: buying the premium looks (all colour themes and letter sets are unlocked) and every form of updating itself.

## How it does it
The project has these parts.

| Part | What it is |
|---|---|
| `core/` | Plain Java without anything from Android, so it can be tested on the laptop. It holds the app's own DICOM reader and writer, its own ZIP reader (also for ZIP64, the variant for very large archives) that unpacks an entry only when it is needed, the grouping into studies and series, the volume (the slices stacked into one block of values), the window, the three views, the anonymiser, the writers for PNG, JPEG and ZIP, and the export logic. |
| `app/` | The Android shell in Java: screens, folder access, sharing, video. |
| `corelint/` | Lets Android's code checker (lint) confirm that `core` calls only Java functions that Android 7.0 has. |
| `tools/golden/` | A small Rust program that runs the current app's image code and writes fingerprint files (short summaries of each result). |
| `tools/check.sh` | The only definition of passing: tests of `core`, both lint runs and a signed release build. |

**Decoders.** Pictures inside a DICOM file are often compressed. The project has its own Java code for each supported method: RLE (run-length encoding), lossless JPEG, ordinary lossy JPEG (baseline, extended and progressive), JPEG-LS and JPEG 2000. Lossless means every value comes back exactly; lossy means small differences are accepted to save space.

**Drawing.** The picture is computed on the processor, not on the graphics chip: the app cuts the slice from the volume, applies the window with a lookup table and draws the resulting image with Android's ordinary drawing functions. The values of the volume (voxels) are kept in shared memory of the system, outside the limited memory area of a Java app (the heap), from Android 8.1 on. Older versions keep them inside the heap, with a lower size limit.

**Video.** MP4 files are made with MediaCodec and MediaMuxer, Android's built-in video encoder and file writer. Files are handed to the share menu through a small content provider (the Android part that lets another app read a file) written for this app.

**Comparison with the current app.** The Java results are compared with the fingerprints of the Rust code (differential testing: two programs get the same input and their answers must agree). Every known difference is written into `docs/DIFFERENCES.md` in the project, marked as open, kept with its reason, closed, or unknown because it was not compared.

### State on 2027-01-02
The check passed: 641 tests of `core` (1 ignored), lint, and a signed release build. The APK (Android Package, the installable file of an app) is about 1.1 MB.

Comparison with the Rust code:

- 3709 of 3709 public test files decode equal; 9 lossy ones differ by at most 1 stored value.
- 53 sources (folders or archives with studies) are listed equal.
- 107 volumes and 594 lines of the three-view cuts are equal.
- 297 exported pictures and video frames are equal by hash (a fingerprint of the exact bytes).
- 3707 files were exported as anonymised DICOM and read back equal.

Seen running, with the signed release APK on emulators of Android 7.0, 8.0, 13, 16 and 17: picking a folder, the study and series lists, a chest X-ray from a ZIP, a magnetic resonance (MR) series of 176 images and the three views. On Android 16 also: a computed tomography (CT, X-ray cross-section pictures) series of 466 images, opened in 2 to 3 seconds with 239 MB outside the heap; window presets; cine; the sideways screen; PNG export with a blacked-out area; MP4; a ZIP of anonymised DICOM, read by a second, independent reader (the Python library pydicom); the share menu; the storage check (a screen that reports what the app keeps on the phone); and a set of broken files without a crash.

The emulator runs found two faults that are fixed: the app closed when a black-out area was drawn, and on Android 7 grey values came back with their two bytes swapped.

### Not proven and open
- Gamma Java as it is now has never run on a real phone. Only its first build, the empty project frame, ran on Giovanni's Motorola [[phone]].
- It has never run on the tester's phone model, and it has not been sent to the tester.
- Speed is not measured.
- The requirement map (`docs/REQUIREMENTS-MAP.md`) sorts the 447 requirements of the current app: 212 kept with a test, 100 kept without a test yet, 123 that do not apply to this app, 3 open and 9 open because they were not checked.

## Where it sits in the pipeline
[[mobile-slicer]] is the reference: Gamma Java takes its functions, texts and expected results from it, and nothing in this project changes it. [[claude-code]] builds the app for [[giovanni]].

## Who receives its output
Giovanni. The tester is meant to receive the app after the tests are complete; that has not happened yet. People who receive an export get the picture, video or anonymised DICOM file.
