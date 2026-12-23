---
id: claude-plugins
title: Claude Code plugins
aliases: [plugins, android-test-pilot]
kind: data
project: laptop-setup
status: active
location: home:.claude/plugins
fed_by: []
feeds: []
sources: [home:.claude/plugins/installed_plugins.json, home:.claude/settings.json]
reviewed: 2026-12-23T04:44Z
---

## What it is
A plugin is an add-on package for Claude Code that brings extra abilities ([plugins documentation](https://docs.claude.com/en/docs/claude-code/plugins)). This page lists the plugins installed on the laptop and says which are switched on.

## What it does
- pyright-lsp and kotlin-lsp (the second one is switched off at present) give Claude "code intelligence" for the Python and Kotlin languages (LSP is the Language Server Protocol, a standard way for an editor or assistant to ask a language tool about errors and definitions).
- session-report produces a usage report of past sessions.
- claude-md-management helps keep CLAUDE.md files (instruction files) in good shape.
- security-guidance warns about risky code.
- feature-dev and pr-review-toolkit provide review and planning agents (sub-assistants for a specific job).
- claude-code-setup recommends automations.
- android-test-pilot analyses Android apps and runs tests on the device; it comes from the `panicgit/android-test-pilot` marketplace.
- rust-analyzer-lsp gives Claude "code intelligence" for the Rust language.

## How it does it
They are installed under `~/.claude/plugins` (the list is in `installed_plugins.json`) and switched on or off in [[claude-code-settings]]. Switched on: pyright-lsp, rust-analyzer-lsp, security-guidance and android-test-pilot. Installed but switched off: kotlin-lsp (since 2026-12-21, see [[user-space-tools]]), session-report, claude-md-management, feature-dev, pr-review-toolkit and claude-code-setup.

Installed versions (from `installed_plugins.json`): pyright-lsp, kotlin-lsp, claude-md-management and rust-analyzer-lsp 1.0.0; feature-dev, pr-review-toolkit and claude-code-setup 1.0.1; security-guidance 2.0.27; android-test-pilot 0.2.2; session-report has no version number and is recorded by the commit `c9308d8f85c0` of its source. Claude Code last updated security-guidance on 2026-12-17, session-report on 2026-12-20 and claude-code-setup on 2026-12-06. All plugins except android-test-pilot come from the official marketplace `claude-plugins-official`; all are installed for the user (`scope: user`), so they apply in every folder.

## Where it sits in the pipeline
Inside every Claude Code session.

## Who receives its output
[[claude-code]].
