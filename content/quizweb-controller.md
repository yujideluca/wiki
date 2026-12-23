---
id: quizweb-controller
title: QuizWeb controller.js
aliases: [web StudyController]
kind: module
project: quizweb
status: active
location: QuizWeb:src/controller.js
fed_by: [quizweb-domain, quizweb-fsp, quizweb-store]
feeds: [quizweb-app]
sources: [QuizWeb:src/controller.js]
reviewed: 2026-12-23T15:32Z
---

## What it is
`controller.js` is the application service of the web twin: the counterpart of the [[study-controller]] of the Android app. An application service is the layer that coordinates storage, logic and clock without drawing anything.

## What it does
It connects the deck, the storage and the clock to the pure functions of [[quizweb-domain]]: sessions, answers, suspending cards, search, daily progress and the calendar. For the FSP-Fälle mode (simulated cases of the FSP, Fachsprachprüfung, the German medical-language exam; [[quizweb-fsp]]) it holds the cases by id, given as a fourth constructor argument; `startCase` starts a run of the case behind the current card, seeded with the clock, `pickInCase` plays a pick and counts a solved step as one answered question for the day (FS-7), and `finishCase` answers that card with `bestanden` or `nicht bestanden` and the grade from the score and the card's phase (`record` passes it to `answer` as a grade override and, for a case, adds no answer of its own).

## How it does it
It has no DOM (Document Object Model, the browser's model of a web page). It takes any store with the right shape: `createMemoryStore` in the tests and the [[quizweb-store]] in the browser. That is why it can be tested without a browser. The clock is a function passed in (`Date.now` by default), so tests can fix the time. `currentMonth` turns today's day number into a month with `DAY_MILLIS` from [[quizweb-domain]].

## Where it sits in the pipeline
Between [[quizweb-app]] (the screens) and [[quizweb-domain]].

## Who receives its output
[[quizweb-app]].

## Notes

`importData` refuses backups whose progress or history is null or an array, and refuses a numeric format version newer than 1. Since 2026-12-23 it keeps a progress entry only when the card identifier matches the entry key, every field has the right type, and no time lies further ahead than the app itself can write (with one day of slack for a clock that runs ahead). Before, a broken entry could silently take a card out of the queues. History counts are kept only when they are positive integers. The number of progress entries left out is returned, and the settings screen shows it.
