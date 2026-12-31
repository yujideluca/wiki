---
id: ralexandria-femoral-stenosis-velocity-scene
title: Femoral stenosis velocity scene
aliases: [femoral-stenosis-velocity, blood speed at an artery narrowing]
kind: data
project: ralexandria
status: active
location: ralexandria:docs/scene-references/femoral-stenosis-velocity.md
fed_by: [ralexandria-scene-protocol]
feeds: []
sources: [ralexandria:docs/scene-references/femoral-stenosis-velocity.md, ralexandria:frontend/src/SceneFemoralStenosisVelocity.elm, ralexandria:docs/forms/femoral-artery.md]
reviewed: 2026-12-31T16:59Z
memory: []
---

## What it is

This page covers the scene reference note and the current Elm scene module for femoral-stenosis-velocity, part of the femoral artery entry in [[ralexandria]]. The reference note was collected before a scene module existed; the current source now contains the implementation.

## What it does

The reference note compares drawings and explanations, records a five-beat storyboard proposal, and lists the choices and values used in the eventual drawing. It also records which topics were left out because the entry did not explain them. The module draws five timed beats: smooth flow, a plaque narrowing, equal-volume blocks passing in equal time, faster flow through the narrowed part, and a Doppler sample with a taller trace peak.

The scene source sets a duration of 43 seconds and has no parameter sliders. Its captions explain the order of the drawing; it is a teaching visual attached to the femoral artery entry, not a separate medical reference.

## How it does it

The reference note distinguishes its initial proposal from the scene as built. The current module supplies the drawing and motion, the caption list and labels, and the Doppler trace. The femoral artery form record also names the scene ([[ralexandria-femoral-artery-form]]).

## Where it sits in the pipeline

The reference record follows [[ralexandria-scene-protocol]] and is used in the scene-building process described by [[ralexandria-scene-pipeline]].

## Who receives its output

The scene builder and reviewer use the reference note and module. Learners see the scene within the femoral artery entry.
