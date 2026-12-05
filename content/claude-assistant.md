---
id: claude-assistant
title: claude-assistant service
aliases: [claude-assistant.service, Remote Control service]
kind: service
project: laptop-setup
status: active
location: home:.local/bin/claude-assistant
fed_by: [user-space-tools]
feeds: [remote-assistant]
sources: [home:.local/bin/claude-assistant, home:.config/systemd/user/claude-assistant.service, ralexandria:tools/upload-progress.sh]
reviewed: 2026-12-05T17:48Z
---

## What it is
This is the small background service that keeps the [[remote-assistant]] alive. It is a "systemd user service" ([systemd](https://en.wikipedia.org/wiki/Systemd) is the Linux program that starts background services and restarts them if they stop). It was set up on 2026-10-10. The service is named `claude-assistant.service` and runs the script `~/.local/bin/claude-assistant start`.

## What it does
It starts a dedicated [tmux](https://github.com/tmux/tmux/wiki) server (tmux is a "terminal multiplexer": a program that keeps a terminal session running even when no window is showing it). Inside it, in a session called `assistant`, it runs `claude remote-control --name yuji-nitro-assistant` in a restart loop from the folder `~/assistant`. Remote Control is the feature that lets Giovanni talk to this Claude session from the Claude app on the phone. A KDE autostart entry also opens a Konsole window (the KDE terminal) attached to that session, so Giovanni can watch it.

## How it does it
Before each launch the loop waits until the network can resolve names: it runs `getent hosts api.anthropic.com` and retries until it succeeds. This is needed because at boot the service starts before the Wi-Fi is connected, and without a working [DNS](https://en.wikipedia.org/wiki/Domain_Name_System) (Domain Name System, which turns names into network addresses) the launch would fail. tmux is a user-space install. To check it: `systemctl --user status claude-assistant`, and to see the screen: `tmux -L claude capture-pane -p -t assistant`.

**Known limit (2026-11-28): no upload tools by default.** In a Claude Code session that was not started in a terminal (Remote Control, as here, the assistant service, or `claude -p`) the upload tools `Artifact` and `ArtifactData` are switched off by default (seen with Claude Code 2.1.332). The environment variable `CLAUDE_CODE_ARTIFACT=1` switches them on. The Ralexandria project works around this with `tools/upload-progress.sh`, which starts a helper session with the variable set for one run ([[ralexandria]], requirement OR-7). On 2026-11-28 Giovanni decided to set the variable for the service itself: the launcher `~/.local/bin/claude-assistant` now has the line `export CLAUDE_CODE_ARTIFACT=1` right after `export MEM_INSTANCE=assistant`, and the service was restarted. Checked on 2026-11-29 in the assistant session that ran after the restart: its tool list holds the tool `Artifact`, and `ArtifactData` is offered as a tool that loads on demand. An upload from that session itself was not tried. Since 2026-11-29 that helper session runs with hooks switched off (`--settings '{"disableAllHooks": true}'`, Ralexandria commit 4d056b9): a Stop hook (the wiki reminder) had made the helper answer a second time, and because `claude -p` prints only its last answer the success line was lost, so an upload that had been done was reported as not confirmed. A real run after the change ended with `UPLOAD RESULT: OK`. Since 2026-12-05 (Ralexandria commit ea8b8d0) the script also passes `--add-dir` with the folder of the progress files to the helper session: the helper starts in `~/assistant`, and the upload tool attaches only files from folders the session may read, so without it the upload was refused ("only files this session is allowed to read can be attached"). The real run after the change ended with `UPLOAD RESULT: OK`.

## Where it sits in the pipeline
It runs on the [[acer-nitro]] and is enabled at boot (the user's "linger" is on, so no login is needed).

## Who receives its output
The [[remote-assistant]].
