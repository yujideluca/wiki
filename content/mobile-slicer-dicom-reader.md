---
id: mobile-slicer-dicom-reader
title: Mobile Slicer DICOM reader (core, steps 14 and 15)
aliases: [dicom module, core/src/dicom, DICOM reading and decoding]
kind: module
project: mobile-slicer
status: active
location: home:dev/mobile-slicer/core/src
fed_by: []
feeds: []
sources: [home:dev/mobile-slicer/DESIGN.md, home:dev/mobile-slicer/core/src]
reviewed: 2026-12-02T02:16Z
---

## What it is
The part of the `core` crate of [[mobile-slicer]] that opens medical image files and turns their pixel data into numbers. DICOM ([Digital Imaging and Communications in Medicine](https://en.wikipedia.org/wiki/DICOM)) is the standard file format of medical images. A study is one examination (for example a CT of the abdomen); a series is one run of the scanner inside it; an instance is one file, and it can hold one slice or many frames. A DICOMDIR is the index file that DICOM CDs carry. The module has no screen code and no Android code, so it also builds for WebAssembly (the format the later iPhone page would use) and for the phone. It was written on 2026-12-01 as plan steps 14 (reading) and 15 (pixel decoding), test first.

## What it does
It opens, from any reader that can jump to any position in the file (a "seekable" reader, which is what an Android content address gives): a single file, a folder (through a small `FileSource` interface that the app fills in; the core never opens a path itself), a folder with a DICOMDIR, and a ZIP file. A ZIP is read in memory and never written to disk. It lists studies and series for a browser screen (description, modality, number of images, date) by reading only the headers, never the pixels. It groups files by Series Instance UID and sorts each series along the slice normal, the direction at right angles to the image, computed from Image Position Patient and Image Orientation Patient; where those are missing it sorts by Instance Number. A DICOMDIR that names missing files is not an error: the existing files are listed and each missing one is reported by name.

It decodes frames to 16-bit samples plus rows, columns, bits stored, signedness, photometric interpretation (how the numbers map to grey or colour), rescale slope and intercept (the line that turns stored numbers into Hounsfield units for CT), pixel spacing, orientation and position. Since 2026-12-01 (MS-315) the header also carries `rescale_widest`: for an enhanced file the widest rescale among its frames, otherwise the file's own rescale. A series whose slices each have their own rescale (every PET series, some MR series) used to be opened with the first file's numbers, so the other slices showed wrong grey values and measurements. Now the app picks one rescale for the whole volume over all slices (`Rescale::common`: the one all slices share, else the widest) and the volume builder (`VolumeBuilder::push_scaled`) converts each slice's stored values from its own rescale to the volume's, counting the values it had to clip; the load report (`LoadReport`) says how many values were converted (`values_converted`) and clipped (`values_clipped`). Supported pixel encodings (transfer syntaxes): uncompressed (explicit, implicit, big endian), Deflated, RLE (8 and 16 bit), JPEG Baseline, JPEG Lossless; JPEG-LS and JPEG 2000 only when the build has the cargo features `jpegls` and `jpeg2000` (they need C libraries, so they are off for WebAssembly). Multi-frame files give one image per frame; enhanced multi-frame files (the newer CT and MR format) take position, orientation, spacing and rescale per frame from their functional groups. 12-bit JPEG Extended, 32-bit RLE, an unknown syntax or a missing codec feature give an `Unsupported` error that names the syntax.

Measured on the laptop, release build, public test sets: listing 466 CT slices 0.03 s, 1059 slices 0.05 s, decoding all 466 frames 0.08 s; the compressed test files of the pydicom project decode to the same values as their uncompressed twins (RLE; and JPEG 2000 and JPEG-LS with the two features on).

## How it does it
Files can be hostile (a stranger's USB stick), and the library dicom-rs is not safe on them: it took 32 s on a 4 GB length field, 13 s on noise, overflowed the stack on 5000 nested sequences and panicked in its RLE decoder. So `guard.rs` walks every file first, checking each length against the bytes that exist, limiting nesting to 24 levels and checking encapsulated fragments; only then dicom-rs parses it. RLE is decoded by our own small decoder. Every limit is in `Limits`. A ZIP is read by our own small reader (the `zip` crate pulls the JavaScript back-end of `getrandom` into every WebAssembly build, which the rule "core has no JavaScript crate" forbids): stored and Deflated entries only, no ZIP64 (over 4 GB or 65534 files) and no encryption, each entry's checksum is checked, and entry count, total size and per-entry size are bounded; names with `..` or absolute paths are dropped. Errors are typed values (`DicomError` with the file name and a reason); nothing panics. The decisions are ADR-0007 and ADR-0008 (ADR means architecture decision record) in the private repository of [[mobile-slicer]]. For the anonymiser the reader gives the parsed object and the decoded samples of every frame in the form the anonymiser takes (`Instance::object`, `Instance::decoded_pixels`), so every syntax the reader decodes can be exported; the broken-file corpus also goes through the anonymiser in the tests.

Tests: about 45 fast tests of the reader (99 in the whole core) with small DICOM files built byte by byte in the test code (all transfer syntaxes, multi-frame, enhanced, hostile files, ZIP bombs), a run over the broken-file corpus in separate threads with a time limit, a mutation test (every truncation and many byte changes of seven valid files), and 7 ignored tests on the real sets, plus one on a real PET series (`pt-cptac-lscc-83`, public, 3.3 MB: 83 distinct slopes; the code before the fix had 979315 values off by more than one step, now the worst error is 0.479 of a step of 0.958) (`cargo test -p slicer-core --release -- --ignored`). Three fuzz targets in `core/fuzz` (`dicom`, `dicomdir`, `zip`) were built and run for about 70 s each with cargo-fuzz: 112,872, 19,887 and 1,158,891 runs, no crash; the ZIP target was run again after the ZIP reader was rewritten: 1,580,109 runs in 66 s, seeded with the broken ZIP files, no crash.

Not proven: opening a PET series on the Motorola phone (MS-315 is proven on the laptop only), any other decoding on the Motorola phone, JPEG-LS and JPEG 2000 on the phone (they compile for Android with the NDK but were not run), JPEG Baseline on aarch64 (the lossy result differs by one grey level between native and WebAssembly), 12-bit JPEG Extended and 32-bit RLE (not supported by design). The ZIP listing inflates each entry fully to read its header, which is acceptable for version 1.

## Where it sits in the pipeline
Inside [[mobile-slicer]], below the volume, MPR and anonymiser modules of `core`, and behind the Tauri app that supplies the file sources. Built by [[claude-code]] at Giovanni's request.

## Who receives its output
The volume builder and the study browser screen of [[mobile-slicer]].
