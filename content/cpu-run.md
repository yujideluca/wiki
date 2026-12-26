---
id: cpu-run
title: cpu-run
aliases: [CPU queue, shared CPU slots]
kind: script
project: laptop-setup
status: active
location: home:.local/bin/cpu-run
fed_by: []
feeds: []
sources: [home:.local/bin/cpu-run]
memory: []
reviewed: 2026-12-26T19:27Z
---

## What it is
cpu-run is a small [Python](https://www.python.org/) script on [[acer-nitro]] that makes all [[claude-code]] sessions share the processor. The laptop's processor runs 12 threads (12 pieces of work at the same moment). Without coordination each session starts as many heavy programs as it likes; on 2026-12-26 about 35 were waiting for the 12 threads and the desktop lagged.

## What it does
A session puts `cpu-run` in front of a heavy command: `cpu-run godot ...`, or `cpu-run -n 4 ...` for a program that uses four threads by itself. The command starts when enough of the 12 places (called slots) are free. `cpu-run --status` lists who is running and who is waiting.

## How it does it
Each slot is a file that the running program keeps locked, so the slot is freed when the program ends, even if it is killed. A session is recognised by its Claude session identifier. While several sessions wait, each gets an equal share; a session that is alone may use all 12. A command started from inside a slot runs at once, so it cannot wait for itself.

It is voluntary: a program started without `cpu-run`, such as a game or the web browser, is not counted or slowed down. Sessions learn about it from a shared rule in the memory system (key `cpu.shared-slots`).

Tested on 2026-12-26 with two simulated sessions running real `sleep` processes: the first took all 12 slots, and after its first round ended the two held 6 each.

## Where it sits in the pipeline
It stands between a session and the heavy programs the session starts, such as tests, builds and game simulations.

## Who receives its output
The sessions of [[claude-code]] running on [[acer-nitro]].
