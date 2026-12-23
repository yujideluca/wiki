---
id: quizweb-store
title: QuizWeb store.js (localStorage)
aliases: [web storage]
kind: module
project: quizweb
status: active
location: QuizWeb:src/store.js
fed_by: []
feeds: [quizweb-controller]
sources: [QuizWeb:src/store.js, QuizWeb:tests/store.test.js]
reviewed: 2026-12-23T15:32Z
---

## What it is
`store.js` is the browser storage of [[quizweb]]. It keeps progress, answer history, daily goal, theme and language in `localStorage` ([localStorage](https://developer.mozilla.org/en-US/docs/Web/API/Window/localStorage) is a small key-value storage that every browser offers to a web page).

## What it does
It saves and loads everything. Because the data lives only in that device's browser, Settings > Backup saves it to a file and reads it back. A restore brings back progress, answer history and daily goal, but not the theme or the language.

## How it does it
Every access is guarded: a browser that blocks storage throws an error, and then the app keeps working from memory for that session. Since 2026-12-23 the player is told so by a notice on every screen, because the progress is lost at reload. Every later write also retries what was refused before, and the notice goes away once everything is stored.

Stored progress or history that cannot be read is not thrown away. The unreadable text is copied to a second key (`quiz.progress.corrupt` or `quiz.history.corrupt`, then `.corrupt.2` and so on) before anything new is written, and a notice with an OK button says so. The key `quiz.damage-unseen` keeps that notice alive across reloads until the player presses OK. The app has no screen to view or restore the copy. `tests/store.test.js` checks all of this.

## Where it sits in the pipeline
Under the [[quizweb-controller]].

## Who receives its output
The [[quizweb-controller]], and [[quizweb-app]] (the screens), which reads and saves the theme and the language directly.
