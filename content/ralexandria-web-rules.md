---
id: ralexandria-web-rules
title: polite.py and the web rules (one waiting clock per website, and blocked sites)
aliases: [polite.py, tools/polite.py, docs/WEB-RULES.md, blocked-hosts.txt, web rules, SB-13, SB-14, one clock for all instances]
kind: program
project: ralexandria
status: active
location: ralexandria:tools/polite.py
fed_by: []
feeds: [ralexandria-fulltext-local]
sources: [ralexandria:tools/polite.py, ralexandria:tests/test_polite.py, ralexandria:docs/WEB-RULES.md, ralexandria:docs/blocked-hosts.txt, ralexandria:docs/REQUIREMENTS.md, ralexandria:CLAUDE.md, ralexandria:docs/DECISIONS-FOR-GIOVANNI.md, ralexandria:tools/fulltext_local.py, ralexandria:tools/review.py]
reviewed: 2027-01-02T01:04Z
memory: []
---

## What it is
A small Python command, `tools/polite.py`, and a rules file, `docs/WEB-RULES.md`, that keep the Claude instances writing [[ralexandria]] from asking one website too often. An instance is one running copy of Claude, the AI (artificial intelligence) model that does the writing; several run at the same time on the laptop. A host is the computer name in a web address, such as `www.ebi.ac.uk`.

The reason: on 2026-12-25 PMC (PubMed Central, a free archive of medical journal articles) showed a reCAPTCHA, a test that asks a visitor to prove to be a person, which a site shows when it suspects automated traffic. Several instances had used PMC at once, each keeping its own 10-second pause, so together they sent requests every few seconds. The site sees one computer, not several instances. Giovanni decided that the run goes on and that PMC is avoided entirely until the reCAPTCHA is gone: only full texts already stored on the laptop are used.

## Architecture
### Context
person g: Giovanni — says when a blocked site may be used again | [[giovanni]]
system s: polite.py — one waiting clock per host and a list of refused addresses
external i: Writing instances — ask before every web request | [[ralexandria-scene-pipeline]]
external f: Full-text resolver — owns the local store of article texts | [[radiology-fulltext-resolver]]

i -ask for their turn from-> s
s -looks into the store of-> f
g -lifts a block through the steering session-> s

### Containers
container w: wait command — refuses a blocked address or waits for the host's turn
container c: cached command — says whether an article's full text is stored locally
store t: State files — the time of the last permission, one file per host, in data/polite/
store b: Block list — docs/blocked-hosts.txt
store k: Full-text store — the cache of the resolver fulltext.py | [[radiology-fulltext-resolver]]

w -reads refused addresses from-> b
w -locks and writes-> t
c -reads records in-> k

## What it does
It offers two commands. Neither makes a network request itself.

- `python3 -I tools/polite.py wait <url>` (a URL, Uniform Resource Locator, is a web address) returns once at least 10 seconds have passed since it last gave permission for that host to any process (running program) on the laptop. It then prints `ok <host> waited <seconds>`, and the caller sends its one request. This is requirement SB-13.
- `python3 -I tools/polite.py cached <identifier>` says whether the article is already stored with its body text, without using the network. The identifier is a DOI (Digital Object Identifier, the permanent code of an article), a PMID (PubMed identifier, its number in the PubMed index), a PMCID (PubMed Central identifier) or a web address. It prints the path of the stored record, or ends with exit code 3. An exit code is the number a command leaves behind to say how it ended.

`wait` also ends with exit code 3, printing `blocked` and the reason, for an address listed in `docs/blocked-hosts.txt` (requirement SB-14). Exit code 2 means an error from outside, such as a malformed address or an unreadable list.

## How it does it
**One clock per host.** For each host there is one small file in `data/polite/`. `wait` locks that file, so that other callers for the same host queue behind it, waits until 10 seconds after the time written there, writes the new time and lets go. A different host has its own file and does not wait.

**The block list.** One line per entry: a host, or a host with the start of a path, then the date and the reason. A host entry matches that host exactly, not its subdomains (names put in front of it). Only the steering session (the Claude session that hands out the work and collects it) edits the list. The committed list (the version saved in the history of the repository, the project folder under version control) holds 53 entries, 9 from 2026-12-25 and 44 from 2026-12-26. Among them:
- PMC and NCBI (National Center for Biotechnology Information, which runs PMC): `pmc.ncbi.nlm.nih.gov`, `eutils.ncbi.nlm.nih.gov`, two path entries under `www.ncbi.nlm.nih.gov` and, since 2026-12-26, the whole host `www.ncbi.nlm.nih.gov`, because a page of its free online medical books (NCBI Bookshelf) also answered with a reCAPTCHA.
- Europe PMC, another archive of articles: `europepmc.org`, whose `robots.txt` (the file in which a site says what automated programs may fetch) shuts out agents, and since 2026-12-26 also the host of its web service, `www.ebi.ac.uk` (EBI, the European Bioinformatics Institute), which answered with the web error code 500 (a fault on the server) five times that day.
- Publishers, article archives and other sites that refused a request, answered with an error or a bot check, or whose `robots.txt` shuts out the project's programs, for example `radiopaedia.org`, `onlinelibrary.wiley.com` and `upload.wikimedia.org` (the host of the picture files of Wikimedia Commons). The decision log of 2026-12-26 planned to unblock `upload.wikimedia.org` later; the committed list still holds it.

PMC is unblocked only when Giovanni says the reCAPTCHA is gone; the run does not test it.

**The rules file.** `docs/WEB-RULES.md` wins over every brief (written instruction to an instance), and every launch text names it. In short:
1. Run `wait` before every request to the internet, by any tool. A redirect (the site sending the visitor on) to another host needs its own `wait`.
2. A blocked address is not requested by any tool or by another address of the same site. The work is looked for elsewhere; if there is no other way it is not read now and not cited.
3. The resolver `fulltext.py` ([[radiology-fulltext-resolver]]) is used only for works that `cached` finds, because its network routes lead to NCBI. The safe way is the Ralexandria wrapper [[ralexandria-fulltext-local]] (requirement SB-15), added on 2026-12-26 after reviewers reached NCBI and PMC through `fulltext.py`: it checks the local cache first and refuses to start the resolver for an absent record. Reviewers can read full texts only this way (requirement RV-26); every other instance should use it too.
4. After a captcha, a bot check, a login page or the web error codes 401, 403 or 429 (access refused or too many requests), the instance stops using that site, does not retry, does not go around it, and reports the address and the time. The steering session then blocks the site for all instances in `docs/blocked-hosts.txt` and reports it to [[giovanni]]. Whether the whole run halts is settled by the project's rule "Automatic run" (until 2027-01-01 it halted when a site shut the project out; since then it goes on, see the last paragraph). In the night of 2026-12-25 the run went on after such refusals, because Giovanni had answered the first one (PMC) that evening with "the run goes on, avoid the site"; applying that answer to the later sites was the steering session's reading. No new entry was started that night, although there was room for one, because writing it and researching its figures and references use the internet and sites had refused the project; only work on local copies went on (row "queue" of `docs/DECISIONS-FOR-GIOVANNI.md`). On 2026-12-26 Giovanni answered the open web questions with "das sollen sie selbst lösen" (they shall solve that themselves), so the steering session now decides them and logs each decision: steps that use the internet run again and new entries are started; the sites that refused stay blocked, and a work that lies there is looked for at another open copy; a new refusal blocks that one site and the run goes on; PMC stays blocked, because the one test request to NCBI's program interfaces was refused by the session's permission check and was not sent another way (not proven whether the reCAPTCHA is gone); the Commons `api.php` stays unused. The same day showed that a written rule alone does not hold with many instances at once: after a 429 from `upload.wikimedia.org` one instance asked six more times; others fetched a file before reading the site's `robots.txt`, or ran `fulltext.py` for a work that was not cached. Each slip was reported by the instance itself, the site was blocked (`upload.wikimedia.org`, `www.mdpi.com`, `sljog.sljol.info`, `mjournal.squ.edu.om`, `jnm.snmjournals.org`, `academic.oup.com`, two more Springer hosts), the launch texts were tightened and the run went on. `www.intechopen.com` and its file server `cdnintech.com` are blocked for another reason: their `robots.txt` allows programs in general but shuts out ClaudeBot by name, and the project keeps to that although its requests carry another name. Recommended and not built: `fulltext.py` should itself refuse the hosts of the block list.
5. A search with the session's own web search tool needs no `wait`, because it is not a request from this laptop to a site; opening a result does.
6. A site's `robots.txt` holds: it is read once per site, after a `wait`, before the first other request there, and no path it forbids to all programs is requested. On Wikimedia Commons (a free library of pictures) `/w/` (with `api.php` and `index.php`, the addresses programs usually use), `/api/` and `/wiki/Special:` are forbidden, except `/wiki/Special:Redirect/page/`. So files are found with the web search or on a `/wiki/File:` or `/wiki/Category:` page and fetched from `upload.wikimedia.org`.

**Limits.** The command only holds back callers that run it first. It does not take any web tool away from an instance, does not see redirects, and does not see a program that skips it.

**Tests and state.** `tests/test_polite.py` has six tests tagged `REQ SB-13` or `REQ SB-14` (a comment naming the requirement a test checks), among them two processes asking at the same time. The test of `cached` loads the crawler's `fulltext.py`, which exists only on the laptop; on the machine of the continuous integration (CI, the GitHub server that runs the checks after every push) it is skipped and reported as skipped, after the CI run of 2026-12-26 failed on it. On the evening of 2026-12-25 the steering session ran the six tests (all passed) and the real commands: two `wait` calls started together for one host were granted 10.00 s apart, a PMC address was refused with exit 3, and `cached PMC8724686` printed the local record. The tool, its tests, the rules file, the block list and the two requirements are committed (saved into the history of the repository, the project folder under version control) as commit `e5dbea1`. The rules file and the block list were changed again the same day with commit `e57d893`, and the rules file once more with commit `7288ba3`. Both changed again on 2026-12-26. The rules file does not match the list in every place: its rule 2 still names the `www.ebi.ac.uk` web service as another way to a work and names only PMC and NCBI as blocked, and its rule 6 still says to fetch Commons files from `upload.wikimedia.org`. Both hosts are on the list, so `wait` refuses them.

Requirement RV-28 makes the reviewer page-fetch tool read the blocked-host list when each reviewer starts and refuse requests of the reviewer's page-fetch tool to listed hosts (an entry with a path counts with its whole host). A list that cannot be read stops the review with a message. It was added after reviewers asked Europe PMC, a listed host, in two reviews.

## Where it sits in the pipeline
It sits in front of every web request made while entries, figures and animated scenes of [[ralexandria]] are researched and written ([[ralexandria-scene-pipeline]]).

## Who receives its output
The writing instances, which send their request only after `ok`, and the steering session, which blocks a refusing site for all instances and reports it to Giovanni. Such decisions are logged in `docs/DECISIONS-FOR-GIOVANNI.md`.

On 2027-01-01 the address `pubmed.ncbi.nlm.nih.gov` (PubMed, the search site for medical articles) was added to the block list: it answered an instance with a bot check, and that instance had sent three requests in one command, so two went out after the check. By Giovanni's rule for the automatic run the writing of new entries was halted until he says it may go on, and the halt is written into `docs/DECISIONS-FOR-GIOVANNI.md`. The site `peerj.com` was added the same day after a refusal (web error code 403).

Later on 2027-01-01 Giovanni dropped the halt: a site that shuts the project out is blocked and not requested again, the steering session finds another way to the same data, tightens the launch texts (one request per command) and goes on. The rule is in the project's `CLAUDE.md` under "Automatic run".
