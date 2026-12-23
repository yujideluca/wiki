---
id: wiki-frontend
title: Wiki front end (Elm)
aliases: [Elm app, Main.elm]
kind: program
project: wiki
status: active
location: wiki:frontend
fed_by: [wiki-article-view, wiki-flow-view, wiki-map-view, wiki-router, wiki-search]
feeds: [giovanni]
sources: [wiki:frontend/src/Main.elm, wiki:frontend/src/TopBar.elm, wiki:frontend/src/UiText.elm, wiki:frontend/src/MapScreen.elm, wiki:frontend/src/MapGeometry.elm, wiki:frontend/src/MapEdges.elm, wiki:frontend/src/MapLabels.elm, wiki:frontend/src/MapCamera.elm, wiki:frontend/src/Globe.elm, wiki:frontend/src/GlobeGrab.elm, wiki:frontend/src/Touch.elm, wiki:frontend/src/Motion.elm, wiki:frontend/static/style.css, wiki:frontend/static/index.html, wiki:server/test/map_css_test.exs]
reviewed: 2026-12-23T17:22Z
---

## What it is
The front end is the part of the wiki you see and click. It is written in [Elm](https://elm-lang.org/) (Giovanni's choice), a language for web pages that refuses to compile many kinds of mistakes, so errors are caught before the page ever runs.

## Architecture
### Context
person g: Giovanni — browses the map and the articles | [[giovanni]]
system f: Wiki front end — the part you see and click
external s: Wiki server — sends the data files | [[wiki-server]]

g -uses-> f
s -sends data files to-> f

### Containers
person g: Giovanni | [[giovanni]]
container ma: Main — state, messages and routes
container mp: Map — the dots, the globe and the filter | [[wiki-map-view]]
container ar: Article — the page with infobox and sections | [[wiki-article-view]]
container fl: Flow chart — draws flowcharts and C4 diagrams | [[wiki-flow-view]]
container sr: Search — ranks suggestions | [[wiki-search]]
container bo: boot.js — starts the Elm program in the page
store da: Data files — the graph and one file per page | [[wiki-site]]

g -uses-> ma
ma -shows-> mp
ma -shows-> ar
ma -asks-> sr
ar -draws diagrams with-> fl
ma -loads-> da
bo -starts-> ma

## What it does
The site shows the name "Data master" in the top bar over the map and in the browser tab title (requirement BR-1); the repository, the `wiki` command and the service keep the name `wiki`. The home screen is the system map ([[wiki-map-view]]) with search and suggestions ([[wiki-search]]), a project filter, a timeline slider and a legend of kinds. Hovering over a dot fills four boxes with its description; clicking a dot opens its article ([[wiki-article-view]]). A "Glossary" link in the top bar leads to the glossary page, and links to other websites open in a new tab. The interface is in English only. Text selection is disabled inside the globe, including its labels, so dragging stays a map gesture; article text remains selectable (MP-10). On a phone (a window 760 pixels wide or less) the map fills the whole screen with a search bar shaped like a pill on top, a tap on a dot opens a balloon, and article pages follow the layout of Wikipedia's mobile site; on a desktop the map is a globe and its dots are elastic (both described in [[wiki-map-view]] and [[wiki-article-view]]).

## How it does it
It is a `Browser.application` (an Elm program that controls the whole page and its address) with the routes `/` and `/p/<id>`. It loads `data/graph.json` once and each article on demand; `boot.js` only starts the program, and nothing about the reader is stored in the browser. The map is dark and cinematic (inspired by "Dark explorer" visualisations) and the articles are light with serif letters, like Wikipedia. The code is split into modules: `Main` (state, messages and the routes), `TopBar` (the top bar and the search field, in a desktop and a phone form), `MapScreen` (the home screen around the map: the project filter, the timeline, the legend, the four boxes and the phone's balloon, each skipped while its inputs have not changed), `MapView`, `MapGeometry` (everything about the dots at rest, kept ready while they spring about), `MapEdges` (the lines between the dots as a few paths), `MapLabels` (which dots get a name, so that no two names overlap; since 2026-11-06 the name of a dot that is not a project is drawn at half the size of a project's name), `MapSize`, `Layout`, `Filter`, `MapCamera` (sizing the map for the window, putting the layout on the sphere, centring on a dot, finding the dot under the pointer, the springs' starting points), `Globe` (the maths of the sphere and its camera) with `GlobeGrab` (what the pointer does to it: turning, zooming, the nearest dot), `Touch` (one finger turns the globe, two fingers pinch) and `Motion` (the elastic movement), `ArticleView`, `WikiText`, `Search`, `UiText` (the interface text) and `Data`. `index.html` marks the page as not translatable, because Chrome's own translation would cover the search bar and rewrite the text the app controls. It is tested with elm-test (requirements MP-1 to MP-6, MP-8, MP-9, LG-2, MB-1 to MB-4, MB-8, LN-1 to LN-3 and LN-5, DY-1 to DY-9, DY-11 to DY-13, LB-1, LB-2, LY-1 and TC-1 to TC-3; MP-7, MP-10, MB-5 to MB-7 and DY-10 are checked by the Elixir test `map_css_test.exs`, which reads the style sheet). Pages with a flow chart are drawn by [[wiki-flow-view]].

## Where it sits in the pipeline
The top of the wiki, served by the [[wiki-router]] after login.

## Who receives its output
[[giovanni]], on the laptop or the phone.


Connected pages in the article infobox use an alphabetical list with full titles, colored kind markers and page links. Titles wrap to keep pages with many connections readable.
