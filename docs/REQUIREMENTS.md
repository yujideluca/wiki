# Requirements

Every promise the software makes, with an ID. A test that checks it carries the tag `REQ <ID>` in a comment;
`tools/pipeline-check.sh --traceability` fails when a requirement has no test or a tag names an unknown requirement.
Source: G = stated by Giovanni, D = derived by Claude Code and accepted (design of 2026-10-22).

| ID | Requirement | Source |
|---|---|---|
| AU-1 | Without a session, every page path answers the decoy page and no real content | G |
| AU-2 | Without a session, /data and /assets paths answer 404 | D |
| AU-3 | Only yujideluca@gmail.com with an e-mail verified by Google gets a session; any other account is refused | G |
| AU-4 | A sign-in callback without the state saved by the same browser's sign-in start is refused | D |
| AU-5 | Logout ends the session | D |
| AU-6 | Every response is no-store and carries security headers; the decoy's CSP forbids network requests | D |
| DC-1 | The decoy page is self-contained (no external URL, no fetch) and contains nothing from content/ | G |
| CO-1 | Every page has the required header fields and the five required sections, non-empty | G |
| CO-2 | Every link, fed_by and feeds points to an existing page, and fed_by/feeds are symmetric | G |
| CO-3 | No orphan pages, except actors and external things | D |
| CO-4 | The privacy scan blocks keys, tokens, passwords, phone numbers and e-mails other than Giovanni's | G |
| CO-5 | A function listed on a page and mentioned by two or more other pages must get its own page | G |
| CO-6 | Every page has a reviewed date or date-and-time in UTC that is not in the future; a page without sources is shown as "may be stale" 30 days after it | D |
| CO-7 | Sources are written repo:path; local mode checks that they and the memory refs exist | D |
| CO-8 | A page of kind skill has a non-empty Steps section: the skill's own definition (rules or steps), so the page is enough to understand the skill | G |
| CO-9 | The first use of every acronym listed in content/_acronyms.tsv is next to its full name (the name appears before it or within 100 characters after it), outside code quotes | G |
| CO-10 | Every skill page carries the complete source SKILL.md, including its description and all instructions, without shortening it. The writer locates and reads that source before writing; the Stop reminder repeats this rule. Local validation compares the copy with the source, and all validation checks its fingerprint and presence; code fences keep source headings and examples separate from wiki structure | G |
| AR-2 | Connected pages appear as an alphabetical styled list of unique direct neighbours, with full titles, kind markers and keyboard-accessible page links; long names wrap on desktop and phone | G |
| AR-1 | On skill pages, Steps appears only in the styled interactive box, with no duplicate plain-text list underneath, on desktop and phone | G |
| BR-1 | The site is called "Data master": the top bar over the map and the browser tab title show that name | G |
| FL-1 | A page of kind actor, project, process or skill has a `## Flow` section: a flowchart written as one line per box (trigger, step, decide, product) and one line per arrow. `wiki check` refuses a flow with no trigger or no product, a box that cannot be reached from a trigger, a box without an arrow out (except a product), a decision without two or more labelled arrows, a loop, an arrow to a missing box, a link to a missing page, a label over 120 characters, or more than 18 boxes | G |
| FL-3 | The article shows the Flow section as a top-to-bottom flowchart: one shape per box (a pill for a trigger, a diamond for a question, a double box for a product), one arrow per arrow line, boxes coloured by the kind of the first page they link to, page names that open those pages, and a legend of the shapes | G |
| FL-4 | The layout puts every arrow's target in a lower row than its source, never overlaps two boxes, draws a plain chain as one vertical line, sets the answers of a question on each side below it, routes an arrow that skips rows through a stopover in each row, gives the same picture for the same text, and does not hang on a loop | D |
| PJ-1 | A page of kind project that lives in a repository (not a `home:` folder) has a `## Architecture` section with two C4 diagrams, `### Context` (exactly one system box among people and outside systems) and `### Containers` (containers and data stores), written in the flow's line format with the box words person, system, container, store and external. `wiki check` refuses an arrow without a label, a box without an arrow, a loop, an arrow to a missing box, more than 14 boxes, or a label over 140 characters | G |
| PJ-2 | A page of kind project that lives in a repository has a `## Engineering practices` section with the six parts of project-template in order (Principles, Decisions, Requirements, Quality gate, Continuous integration, Maintenance) | G |
| PJ-3 | The article draws the Architecture section as two diagrams, one under the other, with person, system, container, data-store and outside-system shapes, the name of each box in bold, a key to the shapes and a caption for each level | G |
| PJ-4 | A page of kind program has the same `## Architecture` section as a project page (two C4 diagrams, PJ-1) but no `## Engineering practices`; `wiki check` refuses a program page without it | G |
| ST-1 | `wiki stale` lists a page when any of its sources changed after the page's reviewed time; commits that touch only the page file never clear it | G |
| ST-2 | A source outside git (home:) counts as changed at the newest modification time of its file or folder | G |
| ST-3 | `wiki stale` prints for each page the source and both times, and exits 1 when it lists a page and 0 when it lists none | D |
| ST-4 | A page that names its own file as a source is never listed because of it | D |
| ST-5 | A source that is a page of the wiki repository counts as changed only when more than its `reviewed` or `since` line changed, and a source whose text was changed by the very commit that last set the page's `reviewed` line is covered; any other source commit after the review minute keeps the page stale (no grace period) | D |
| ST-6 | `wiki publish` refuses to push a commit whose `reviewed` line is behind a source that already existed, and names the page and source; local `wiki:` sources resolve against the selected `WIKI_ROOT`, including new files present only in its isolated worktree | G |
| ST-7 | When scanning a Claude cloud-sync bucket under `home:.claude/skills/synced`, use the manifest's valid `lastUpdated` time for the bucket and ignore the write times of `manifest.json` and `.last-complete-round`. Keep watching real skill files and folders, and detect sync additions/removals through `lastUpdated`. An invalid or missing manifest or missing listed skill warns and falls back to ordinary modification times; identically named files elsewhere remain watched | G |
| LG-1 | The wiki is English only: each page is one file `content/<id>.md`, and `wiki check` refuses any other file named `<id>.<language>.md` (for example `.de` or `.pt-BR`), naming the file and saying to delete it | G |
| LG-2 | The interface and every article are in English only: the top bar and the menu have no language switch, and the build writes one article file per page (`data/pages/<id>.json`) | G |
| BU-1 | The build writes graph.json (nodes, feeds and mentions edges) and one article per page | D |
| BU-2 | A page's since date is its header value, else the first commit of its sources | D |
| BU-3 | A page of kind reference (the glossary) can link to any page without drawing edges on the map | G |
| UP-1 | The Stop hook blocks only for code changes the wiki covers (or new files) since the last publish, at most once per session per change set, never when a stop hook is already active | G |
| UP-2 | wiki publish refuses when the local check fails, and commits only content/ | G |
| UP-3 | The Stop hook message tells Claude to record a page it checked and found right by setting its reviewed time, and keeps "review: no page change" for changes no page describes | G |
| UP-4 | wiki publish adds a Co-Authored-By line only when the publishing session gives one (--co-author or WIKI_CO_AUTHOR, format "Name <email>"); no fixed name, and a malformed value is refused | G |
| UP-5 | wiki --help, -h and help print the usage and run nothing; an unknown or malformed option prints the usage and runs nothing (exit 2), so a typo can never trigger a publish | G |
| UP-7 | A publish moves the hook's stamp forward only when no page is still behind a change and no new file is uncovered since the previous stamp; a missing stamp makes the hook list the pages that are behind (silent only when none is), a malformed or future one is always reported, none is ever repaired over a live obligation, and linked worktrees and same-second commits are watched; the hook names only pages that are really behind | D |
| UP-8 | The Stop hook decides exactly as before but asks each read-only question (where a path really points, a git query) at most once per run and resolves paths in-process, so it ends well inside its 30-second hook timeout | G |
| UP-9 | The Stop hook lists a new file as "no page covers" only while the file still exists in its repository: a file added and then deleted or moved since the last publish is not asked for | G |
| UP-10 | `wiki hold PROJECT -m REASON` makes the Stop hook stop demanding pages for the code of that project (a milestone is still open) and print one notice line with the project, start, expiry, reason and held page count; other projects still demand as before, the held pages stay pending (the publish stamp is not moved) and come back when the hold is released or expires (default 12 hours, at most 72) | G |
| UP-11 | A hold marker is written by rename; `wiki release PROJECT` removes it; an expired marker is ignored; a missing, empty, torn, foreign or unreadable marker, and one that spans more than the maximum or starts in the future, holds nothing, so a broken file never hides an obligation; two sessions holding or asking at once overwrite nothing | G |
| UP-12 | The Stop hook decides exactly as before but finds a source's git top folder without starting a program and asks the independent `git log` questions of all pages in parallel, so a run on the real tree stays well inside its 30-second timeout under load | G |
| MP-1 | Search suggests matching pages (title and aliases) while typing, best match first | G |
| MP-2 | Hovering a node fills the four info boxes; clicking a node opens its article | G |
| MP-3 | Links written [[id]] in an article lead to that article | G |
| MP-4 | The map can be filtered by project and by date (timeline) | D |
| MP-5 | On windows wider than 1100 px the map is as tall as the window allows and leaves only the height of the four info boxes below it, so hovering a node never makes the page scroll; a text longer than its box scrolls inside the box | G |
| MP-6 | The map layout takes the shape of the map area: on a wide window the nodes spread over the full width, on a tall one over the full height; distances only grow, none shrinks, and every node keeps its place relative to the others | G |
| MP-7 | Hovering a node lights it, its neighbours and its edges within 80 ms: every transition on the map is at most 0.08 s | G |
| MP-8 | A link to another site in an article opens in a new tab; a link to a wiki page stays in the tab | G |
| MP-9 | The top bar of every screen links to the glossary page | G |
| MP-10 | Text inside the globe cannot be selected by dragging or pressing its labels; article text remains selectable | G |
| MB-1 | On a phone-width window (760 px or less) the map fills the whole screen and the search bar floats over its top with the menu button inside it | G |
| MB-2 | On a phone, tapping a node opens a balloon over the lower part of the map with what it is, what it does, what feeds it, who receives its output and a link to its page; tapping a node never leaves the map by itself | G |
| MB-3 | On a phone the balloon's neighbours are buttons that select that node, and the search selects the node it finds | D |
| MB-4 | On a phone an article shows its title, lead and infobox first, and every other section starts closed and opens when its heading is tapped | G |
| MB-5 | The lit step of a process page is drawn whole: its circle, glow and growth are not cut off by the box around the steps | G |
| LN-1 | The map is a globe seen in perspective (every dot is a unit vector on a sphere, north is held up, one camera for the whole frame): dots in the middle are bigger and further apart, dots near the rim smaller, closer and flattened along the turn, and no dot is drawn outside the ball | G |
| LN-2 | Detail follows the camera: at the first view only the projects can have a label (see LB-1: not if it would overlap another); as you zoom in, the dots in the middle get theirs first and the dots near the border have none, and the dashed "mentions" lines are left out there unless lit | G |
| LN-3 | A pointer position finds the dot under it by the camera maths (the nearest dot within its drawn radius plus 8 pixels, among the dots that are seen; there are no invisible discs in the page), so dragging and clicking work where the dots are drawn | D |
| DY-1 | The dots have an elastic layer on top of the layout: at rest every displacement is zero (the layout, MP-6, is unchanged) and when everything has settled no animation frames are requested | G |
| DY-2 | Pressing a dot and moving the mouse drags it, its neighbours stretch along and contract back when it is let go; a press without movement still opens the page and a drag never does | G |
| DY-3 | Hovering a dot draws its neighbours a fifth of the way towards it, and they return when the pointer leaves | G |
| DY-4 | On first load the dots spring open from the middle, and after a window resize they spring from where they were to their new places instead of jumping | G |
| MB-6 | On a phone the map has no CSS transitions and no dashed lines, so a tap, a pan and a pinch keep frames short (measured on the phone before the lens: 118 ms a frame after a tap with them, 19 ms without) | G |
| MB-7 | The page declares itself not translatable, so the browser's own translation offer neither covers the search bar nor rewrites the app's text | D |
| MB-8 | On a phone, choosing a search result closes the keyboard, and a change of the window's height alone (keyboard, address bar) keeps the map's zoom and place | D |
| DY-5 | A dot answers the pointer at its resting place, not where the elastic movement has drawn it, so motion never slides a dot under or out from under a still pointer: the highlighted dot does not change while the pointer is still | G |
| LN-5 | On both desktop and phone the globe is a round ball (a circle) that starts fitting the free area exactly; the first part of the zoom grows the ball (up to 1.707 times, so the edges of the area cut part of it), from there the camera moves in and the dots spread; a dot beyond the rim is on the far side and is not drawn | G |
| DY-6 | The phone's elastic movement is slightly less elastic than the desktop's (stiffer spring, less following of neighbours, more friction), and tapping a dot draws its neighbours in a little, as hovering does on a desktop | G |
| DY-7 | Nothing the elastic movement displaces answers the pointer (neither a pulled dot's drawing nor its label, and while a dot is lit no other dot's label answers it); the dots are found at their resting places, so a dot's hit area has the shape of the resting dot and does not grow when the dot is lit, and a dot's label and the dashed lines are judged at the resting place, so a still pointer never changes the hovered dot and detail never flickers | G |
| DY-8 | While the dots spring about, only the dots the springs have displaced are placed on the globe again: everything that depends on the layout, camera and filter is computed once and kept (refreshed only when one of them changes), a displaced dot is still placed exactly as before, the springs are stepped in one pass over one array (a dot nothing reaches is exactly at zero, and with every dot at rest and nothing pulling nothing is done), and lighting a dot changes the classes of the lit dot and its neighbours only, the stylesheet dims the rest | G |
| DY-9 | While the globe is turned by the pointer, a dot is dragged or fingers are down, the dots passing under the pointer are not looked for: none is lit or put out, no spring starts and no label is created or removed by them; a pointer that is only moving still lights the dot under it | G |
| DY-10 | The map is drawn on a layer of its own (`will-change: transform` on `svg.map`), so that turning the globe and moving the dots do not make the browser draw the rest of the page again | G |
| DY-11 | However far the globe is zoomed, a dot grows at most 3.5 times its size at the first view, so that dots stay small against the distances between them (DY-13 sets the tighter limit that holds now); a dot answers the pointer within its drawn radius (the ellipse as drawn, not only the base radius) plus 8 pixels | G |
| DY-12 | The lines between the dots are drawn as a few `path` elements grouped by kind (feeds or mentions) and by stroke width in quarter-pixel steps, not as one element per line; the arrowhead of a feeding line is a triangle at the same place as the marker had it (tip 6 stroke widths before the dot, base 11 before, 5 wide), in a path of its own; the lines of the lit dot stay single elements with the marker | G |
| DY-13 | The dots are small and spread as the reader zooms in: at the first view an ordinary dot is at most 9 pixels wide (base radius 4, projects 7); from the first view to the deepest zoom the middle dot grows at most 2.2 times (the camera's magnification is cancelled to the zoom to the power 0.4, at most 2 times) and never shrinks by more than a tenth; the depth cue (dots nearer the middle than the rim are bigger, 0.4 to 1.6 times) compares a dot with the middle at the current zoom, not with the first view; so a dot's width against the distance to its neighbour falls at every step of the zoom | G |
| LB-1 | The names written beside the dots are readable: no two names on the map overlap, at any zoom and turn, however many dots deserve one; a name that does not fit waits for more zoom. The lit dot's name is always written, and neighbours of the lit dot are not forced to have one | G |
| LB-2 | When names compete for a place, the project wins over other dots, and among equals the dot nearer the middle of the view; the choice does not depend on the order of the dots, so it does not flicker; the name of a dot that is not a project is drawn at half the size of a project's | G |
| LY-1 | The force layout is computed a few steps per animation frame instead of in one block, so the page keeps answering while it settles (on the phone the single block froze the page for about 3 seconds); run in slices it gives exactly the layout of a single run | G |
| TC-1 | On the map one finger pans (the point of the globe under the finger stays under it) and two fingers pinch around their midpoint | G |
| TC-2 | Nothing but a pinch zooms the map by touch: a double tap, quick repeated taps or circles of one finger never zoom it | G |
| TC-3 | Every touch event restates the fingers that are down, so a missed lift cannot leave a phantom finger that turns the next touch into a pinch | D |
| TB-1 | A table in an article can be read: its cells have space and a line below, and one wider than the page scrolls inside itself, not with the whole page | G |
