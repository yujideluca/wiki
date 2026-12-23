---
id: quizweb
title: QuizWeb (German Quiz, web)
aliases: [german-quiz-web, web twin]
kind: project
project: none
status: active
location: QuizWeb:
fed_by: [claude-code, quizapp]
feeds: [check-web-sync, github-pages]
sources: [QuizWeb:README.md, QuizWeb:src, QuizWeb:sw.js, QuizWeb:tests/fsp.test.js, QuizWeb:tests/bughunt.test.js, QuizWeb:tests/offline-cache.test.js, QuizWeb:DESIGN.md, QuizWeb:docs/TESTES-AUTOMATIZADOS.md, QuizWeb:pipeline-check.toml, QuizWeb:.github/workflows/test.yml, QuizWeb:CLAUDE.md]
reviewed: 2026-12-23T15:32Z
---

## What it is
QuizWeb is the web version of the German quiz, made so that it works on an iPhone. It is a PWA (progressive web app: a web page that can be installed on a phone like an app and keeps working offline, see [PWA](https://en.wikipedia.org/wiki/Progressive_web_app)), served by [[github-pages]]. The repository is `yujideluca/german-quiz-web` and the folder is `~/dev/QuizWeb`. It is the "web twin" of [[quizapp]].

## Flow
trigger t1: Giovanni opens QuizWeb in a browser, for example on an iPhone | [[github-pages]]
step s1: The service worker caches the app so it works offline | [[quizweb-service-worker]]
step s2: The controller runs a study session with the pure logic | [[quizweb-controller]], [[quizweb-domain]]
step s3: Questions and translations are loaded | [[quizweb-content]]
step s4: Progress is saved in the browser of that device | [[quizweb-store]]
product p1: Study sessions that work offline; Settings > Backup saves progress
trigger t2: The stable Android app changes its questions, translations or modes | [[quizapp]]
step s5: check-web-sync compares the files, the modes and the web clone's pushed state | [[check-web-sync]]
decide d1: Does the web twin match?
step s6: Ports the change, bumps the cache version, runs the tests, pushes
trigger t3: A push to the repository | [[quizweb-ci]]
step s7: Tests run, including who may import whom, plus the pipeline-check limits | [[pipeline-check]]
decide d2: Did everything pass?
step s8: GitHub Pages publishes the push within about a minute | [[github-pages]]
product p2: The twins are in step
product p3: A new version for every browser
product p4: Nothing is published

t1 -> s1
s1 -> s2
s2 -> s3
s3 -> s4
s4 -> p1
t2 -> s5
s5 -> d1
d1 -yes-> p2
d1 -no-> s6
s6 -> s7
t3 -> s7
s7 -> d2
d2 -yes-> s8
d2 -no-> p4
s8 -> p3

## Architecture
### Context
person p: Player — studies on an iPhone or any browser | [[giovanni]]
system w: German Quiz web — six-mode quiz that works offline
external g: GitHub Pages — serves the site | [[github-pages]]
external a: German Quiz Android app — source of questions and test vectors | [[quizapp]]
external b: Browser storage on the device — keeps the progress

p -studies in-> w
g -serves-> w
a -shares questions and test vectors with-> w
w -keeps progress in-> b

### Containers
person p: Player | [[giovanni]]
container ui: Screens — buttons, cards, calendar | [[quizweb-app]]
container ct: Controller — the one door the screens use | [[quizweb-controller]]
container dm: Domain — scheduler, grader, queue; no browser | [[quizweb-domain]]
container ch: Content — turns words into cards | [[quizweb-content]]
container i: Texts — the interface in four languages | [[quizweb-i18n]]
container sv: Store — saves and loads progress | [[quizweb-store]]
store ls: Browser storage — progress lives here
store vw: Word lists — the same files as the app | [[vocab-tsv]]
container sw: Service worker — keeps an offline copy | [[quizweb-service-worker]]

p -taps-> ui
ui -calls-> ct
ui -reads texts from-> i
ct -applies the rules of-> dm
ct -builds cards with-> ch
ct -saves through-> sv
ch -reads-> vw
sv -writes to-> ls
sw -keeps a copy of-> ui

## What it does
It has the same six modes, scheduler, daily goal and streak calendar as [[quizapp]], and works offline. The port of the sixth mode, FSP-Fälle (simulated cases of the FSP, Fachsprachprüfung, the German medical-language exam; [[quizweb-fsp]]),has 58 cases in the 2 MB file `vocab/fsp_cases.json` and went live on 2026-11-06 together with the stable Android release 2.8.0: GitHub's `main` (commit 3cd443b), which GitHub Pages serves, has it, and the live site served `sw.js` `v14` that day. The port of app 2.9.0 (script-style cases, each solved step counted for the day, `sw.js` `v15`) went live on 2026-11-07 with the stable app release (commit 41b11f1 on `main`, live site served `v15`). The progress lives in the browser of that device and is separate from the Android app; Settings > Backup saves and restores it. Since 2026-12-22 the live `sw.js` says `v16` (comments in `src/store.js` changed; no change in behaviour).

## How it does it
It is plain JavaScript in ES modules (the standard way to split JavaScript into files), with no build step and no dependencies. The parts are: [[quizweb-domain]] (pure logic), [[quizweb-fsp]] (the FSP cases, pure too), [[quizweb-content]], [[quizweb-controller]], [[quizweb-i18n]] (the interface texts and languages), [[quizweb-store]] and [[quizweb-app]] (the last two are the only modules that touch the browser), plus the offline cache [[quizweb-service-worker]]. The test `tests/architecture.test.js` holds who may import whom, and [[quizweb-ci]] runs `npm test` and the limits of [[pipeline-check]] on every push.

## Where it sits in the pipeline
It is the twin of [[quizapp]] (decision ADR-0006 there; an ADR is an architecture decision record, a short note that keeps the reasons for a decision): it reads the same vocabulary files and the same conformance vectors, and [[check-web-sync]] in QuizApp compares them. A port of Android features that are still in beta waits on a branch `web-<version>` and is merged to `main` when the app is promoted.

## Who receives its output
Giovanni's iPhone, or any browser, through [[github-pages]].

## Engineering practices
How this project follows the golden path of [[project-template]].

### Principles
1. **The domain stays pure**: the scheduler, grader and queue know nothing of the browser. Only `app.js` and `store.js` may touch it, and `tests/architecture.test.js` holds those dependency rules.
2. **The web behaves like the app**: conformance vectors shared with the Android app, checked by `tests/conformance.test.js`.
3. **The gate decides**: `tools/quality_gate.sh` runs the tests and the fitness checks, and continuous integration runs the same script.
4. **A port waits for the app**: the web ports the latest released app version; a version still in beta waits on a branch.

Since 2026-12-22 the repository's `CLAUDE.md` (working notes for Claude sessions) also holds the four rules of the [[code-structure-guideline]]: errors are loud, a general interface is written late, files are split by meaning, and an unclear structure comes from a short throwaway trial.

### Decisions
There is no `docs/adr/` folder, and `DESIGN.md` is minimal on purpose: it holds only the decision log, with two rows: the monthly review of 2026-12-14 and the new code rules of 2026-12-22 (each row has a Type from the ISO/IEC/IEEE 14764 maintenance categories). The rest of the design (diagrams, containers) is not written; that gap is open issue 2. Until then the choices are written in `README.md` (no build step and no dependencies, plain ES modules; the service worker tries the network first; a standalone maintenance release may ship fixes without waiting for the app). The matching decisions for the app are in [[quizapp-adrs]].

### Requirements
The web project has no requirements list of its own: its requirements are in the app's list (`docs/REQUIREMENTS.md` in QuizApp, for example WB-1, the web version behaves like the app). The behaviour is pinned by the test files in `tests/` (domain, content, controller, texts, architecture rules, bug-hunting tests, FSP cases, and the offline cache; 104 tests on 2026-12-14, observed with `npm test`) and by the conformance vectors shared with the app ([[quizweb-conformance]]).

### Quality gate
The gate `tools/quality_gate.sh` has two steps: `npm test` (the whole web test suite) and the fitness checks of `pipeline-check`, which write a report to `build/pipeline-check/report.json`.

### Continuous integration
Continuous integration (CI) means automatic checks on every push. The workflow `test.yml` runs the gate on GitHub for every push and pull request ([[quizweb-ci]]). The tests need only Node 22 and no other packages; the job also installs Rust (a programming language) to build `pipeline-check`.

### Maintenance
Technical debt is tracked as GitHub issues labelled `debt` (P1 to P3) under the [[maintenance-policy]]. The [[monthly-architecture-review]] checks the project every month; the review of 2026-12-14 ran three weeks late (it was due 2026-11-22) and the next is due 2027-01-11. Open debt issues (checked 2026-12-23): 2 (no full design file) and 3 (hypothesis: one failed fetch of the 2 MB FSP file at start disables all six modes). Issues 4 (a malformed backup could drop cards from the queue) and 5 (the score of an FSP case without steps) were fixed on 2026-12-23. Issue 1 (protection of `main`) was closed on 2026-12-14 as outdated.

## Notes

The standalone maintenance deployment of 2026-10-26 includes sharp-s search, the zero-goal progress calculation and backup-import checks. Its offline cache key was `v12`; a code tidy-up of 2026-11-06 (one shared helper, no behaviour change, 81 tests passing) raised it to `v13`, and the FSP-Fälle port raised it to `v14`. Maintenance fixes can ship independently of another Android release; ports of unreleased Android features still wait on their app release. GitHub protects `main` by requiring the `test` check, including for administrators, and forbids force pushes and branch deletion. The maintenance commit passed all 81 tests and the GitHub Pages deployment.

The maintenance release of 2026-12-23 (commit 7556c2a, `sw.js` `v18`) fixed the backup import, the score of a case without steps, and blocked or damaged browser storage ([[quizweb-store]], [[quizweb-controller]]). The live site was checked in headless Chrome (a browser without a window) at 390 and 1200 pixels wide. Not checked: Safari, iPhone and Firefox.

The monthly review of 2026-12-14 (commit 2aa2ae5 on `main`, the CI check `test` green) changed no application code and deployed nothing. It added `DESIGN.md` and `tests/offline-cache.test.js`. The new test file has 3 tests and guards one promise: every file the page loads (the modules in `src/`, the files in `i18n/`, the word lists named in `src/app.js`, `index.html`, `style.css`, `manifest.webmanifest`) is named in the file list of the service worker `sw.js`, every name in that list exists, and the cache name carries a version constant that can be bumped. Without it, a new module or word list would work online and fail offline. The review also added a backup round-trip test for FSP progress in `tests/bughunt.test.js` and recorded the work in `docs/TESTES-AUTOMATIZADOS.md`. `pipeline-check` v0.8.0 in local mode: the decision-log row records 7 checks ok, 0 failures, 0 warnings. The pushed commit went to a short branch first, CI passed there, and then it went to `main`, because `main` requires the `test` check, administrators included. Not proven: the offline behaviour in a real browser, and nothing was run on the phone; the new test reads the file list as text and does not run the service worker.
