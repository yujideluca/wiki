---
id: skills
title: Skills
aliases: [Claude skills]
kind: project
project: none
status: active
location: home:.claude/skills
fed_by: []
feeds: []
sources: [home:.claude/skills, machine-bootstrap:mb.toml]
reviewed: 2026-12-23T04:44Z
---

## What it is
A skill is a packaged set of instructions that Claude loads when a task of that kind comes up ([skills documentation](https://docs.claude.com/en/docs/claude-code/skills)). Think of it as a recipe book chapter that Claude reads only when the request matches: a chapter on correcting German, one on debugging, one on laptop repair. Each skill is a folder containing a file `SKILL.md`: first a name, then a "description" that decides when the skill is loaded, then the instructions. Giovanni's skills are kept in `~/.claude/skills`; the Claude app has its own copies ([[claude-ai-skills]]).

## Flow
trigger t1: Giovanni asks for a task | [[giovanni]]
step s1: Claude always sees the list of skill names and descriptions | [[claude-code]]
decide d1: Does the request match a description?
step s2: Claude works without a skill
step s3: Claude loads that skill's full text
step s4: Claude follows its instructions
trigger t2: Giovanni wants a new or rebuilt skill
step s5: skill-forge builds and tests it | [[skill-skill-forge]]
step s6: It is saved as a folder with a SKILL.md file in ~/.claude/skills
product p1: A task done the way Giovanni wants it done
product p2: A new skill, with its own wiki page
product p3: Separate copies for the Claude app | [[claude-ai-skills]]

t1 -> s1
s1 -> d1
d1 -yes-> s3
d1 -no-> s2
s3 -> s4
s4 -> p1
s2 -> p1
t2 -> s5
s5 -> s6
s6 -> p2
s6 -> p3

## What it does
The skills encode how Giovanni wants recurring tasks done: German training, clinical answers, appraisal of scientific articles, applications to Germany, Magic: The Gathering, safe browser automation, laptop repair, and the development process (brainstorming, debugging, verification, maintenance reviews, building tests and building skills). Each skill has a page in this wiki that contains its own definition, so you never need to open the `SKILL.md` file to understand it.

## How it does it
Claude sees the list of names and descriptions in every chat; when a request matches a description, it loads that skill's full text and follows it. In Claude Code a skill can be switched off without deleting it: the `skillOverrides` entry of `~/.claude/settings.json` maps a skill name to `"off"`, which takes it out of that list (delete the entry to bring it back). Off there since the health check of 2026-12-21: `alemao-goethe-fsp` (one use in Claude Code, on 2026-11-03) and `deutsch-gespraech-memory` (it serves a Claude app project, never Claude Code); both stay active in the Claude app. The entry for `deutsch-gespraech-memory` does not take effect: this skill comes from a synced plugin (an add-on package) and was still in the Claude Code skill list on 2026-12-23. New or rebuilt skills go through [[skill-skill-forge]]. The folder was once filled by the retired pipeline ([[retired-workflow-pipeline]]); the skills are now ordinary folders. Besides the 22 skill folders, `~/.claude/skills` holds a `synced` folder: Anthropic's cloud skill sync keeps there a downloaded copy of the skills of the Claude app ([[claude-ai-skills]]), one subfolder per skill (29 on 2026-12-23; 28 on 2026-11-25, 27 on 2026-12-14: the sync moved `setup-writing-style` and `artifact-emulator` to `.trash` on 2026-12-03 and 2026-12-04, and the files of `built-in-browser` and `chrome-browser` date from 2026-12-10; on 2026-12-23 the manifest's own last-change time is 2026-12-22 21:38 UTC and the newest skill changes are those of `android-widget-builder` and `iphone-widget-builder` on 2026-12-22; `skill-creator` changed on 2026-12-07 and `import-memory` on 2026-11-24) and a `manifest.json` file that lists each skill's name, description, origin and last change. The sync rewrites it on its own (twice in the evening of 2026-11-06 alone, at 21:50 and 22:00 UTC). A skill removed in the app is moved by the sync into the hidden folder `.trash` beside it. These copies appear in the skill list with the prefix `anthropic-skills:`; the 13 that duplicate a local skill are switched off in [[claude-code-settings]] (`skillOverrides`). Since 2026-11-18 the same entry also switches off seven of the local skills (20 then, 22 now that `yuji-grill` and `parallel-instances` exist) that Claude Code had never used (`analise-artigo-cientifico`, `browser-automacao-segura`, `click-protocol`, `ligamagic-listas`, `ligamagic-replicar-carrinho-nas-lojas`, `minimize-site-approvals`, `regras-magic`): their folders stay, but Claude Code no longer lists them. [[machine-bootstrap]] captures the locally maintained skill folders but excludes `synced` and `.trash`; the cloud-synced copies return after signing in.

## Where it sits in the pipeline
Beside every task: a skill is loaded by the Claude instance when its description matches the request.

## Who receives its output
[[claude-code]], the [[remote-assistant]] and, through their copies, the [[claude-app]].

## Notes
- [[skill-brainstorming]]
- [[skill-yuji-grill]]
- [[skill-systematic-debugging]]
- [[skill-verification-before-completion]]
- [[skill-adb-android-control]]
- [[skill-skill-forge]]
- [[skill-wiki-page-writer]]
- [[skill-revisao-manutencao]]
- [[skill-gerar-teste-automatizado]]
- [[skill-alemao-goethe-fsp]]
- [[skill-consulta-clinica]]
- [[skill-analise-artigo-cientifico]]
- [[skill-candidatura-alemanha]]
- [[skill-bias-risk-triage]]
- [[skill-browser-automacao-segura]]
- [[skill-click-protocol]]
- [[skill-minimize-site-approvals]]
- [[skill-ligamagic-listas]]
- [[skill-ligamagic-replicar-carrinho-nas-lojas]]
- [[skill-regras-magic]]
- [[skill-reparo-kubuntu]]
- [[skill-parallel-instances]]

20 of the 22 locally maintained skills have separate installed Claude and Codex copies, in `~/.claude/skills` and `~/.agents/skills`; [[skill-yuji-grill]] (a manual-only interview, added 2026-11-30) exists for Claude Code only. Their pages now retain both complete original `SKILL.md` files in Notes, beside the readable explanations. This includes the entire frontmatter description and instructions, rather than only a trigger summary. Referenced auxiliary files are not embedded. The complete-source rule and its checks are described in [[wiki-content]] and [[wiki-skill-source]]. [[skill-parallel-instances]] (a procedure for work with 3 or more steps that can run at the same time, added 2026-12-21) also exists for Claude Code only.


Codex-owned adaptations live in [[codex-skills]] and are installed by [[codex-skillsctl]]. Vendor document skills stay vendor-managed. The following registry lists every Codex adaptation; each link contains its complete source.

| Skill | Version |
|---|---|
| [[skill-adb-android-control]] | Codex |
| [[skill-alemao-goethe-fsp]] | Codex |
| [[skill-analise-artigo-cientifico]] | Codex |
| [[skill-bias-risk-triage]] | Codex |
| [[skill-brainstorming]] | Codex |
| [[skill-browser-automacao-segura]] | Codex |
| [[skill-candidatura-alemanha]] | Codex |
| [[skill-click-protocol]] | Codex |
| [[skill-consulta-clinica]] | Codex |
| [[skill-deutsch-gespraech-memory]] | Codex |
| [[skill-gerar-teste-automatizado]] | Codex |
| [[skill-google-workspace]] | Codex |
| [[skill-import-memory]] | Codex |
| [[skill-ligamagic-listas]] | Codex |
| [[skill-ligamagic-replicar-carrinho-nas-lojas]] | Codex |
| [[skill-minimize-site-approvals]] | Codex |
| [[skill-morning]] | Codex |
| [[skill-regras-magic]] | Codex |
| [[skill-reparo-kubuntu]] | Codex |
| [[skill-revisao-manutencao]] | Codex |
| [[skill-setup-writing-style]] | Codex |
| [[skill-skill-forge]] | Codex |
| [[skill-systematic-debugging]] | Codex |
| [[skill-verification-before-completion]] | Codex |
| [[skill-wiki-page-writer]] | Codex |

The source still covers the whole skills folder. [[wiki-stale]] excludes the write times of the two cloud-sync metadata files and their containing bucket folder when the manifest provides a valid last content-change time. Real skill content and sync additions/removals remain watched. This prevents a no-change sync from reopening the page after every review. [[skill-import-memory]] now includes the live Claude source as well as the Codex adaptation and its historical source baseline.
