---
id: plasma-panel-watcher
title: Plasma panel watcher (plasma-painel-vigia)
aliases: [plasma-painel-vigia, panel watcher, plasmashell watcher]
kind: service
project: laptop-setup
status: active
location: home:.config/systemd/user/plasma-painel-vigia.service
fed_by: []
feeds: [acer-nitro]
sources: [home:fixes/plasma-painel-vigia.sh, home:.config/systemd/user/plasma-painel-vigia.service, home:fixes/LEIAME.md]
since: 2026-12-07
reviewed: 2026-12-14T11:05Z
---

## What it is
This is a small background service on Giovanni's laptop ([[acer-nitro]]) that brings back the taskbar when it disappears. The taskbar is the bar at the edge of the screen with the start menu, the clock and the open windows. In KDE Plasma (the desktop of Kubuntu) a program called `plasmashell` draws that bar, which Plasma calls the panel. The watcher is a shell script, `~/fixes/plasma-painel-vigia.sh` ("vigia" is Portuguese for "watchman"), started by a systemd user unit (a configuration for [systemd](https://en.wikipedia.org/wiki/Systemd), the Linux program that starts and watches background services; see [[wiki-service]] for another one). The unit is `~/.config/systemd/user/plasma-painel-vigia.service`.

Status as of 2026-12-14: installed, enabled and running (it was started again by the reboot of 2026-12-11), but **not proven end to end**. The event it reacts to could not be reproduced on purpose. Its journal shows that it has run its restart sequence nine times on real events, between 2026-12-07 at 09:59 and 2026-12-11 at 12:03 (each time "telas sumiram; esperando voltarem", then "reiniciando plasmashell" about four seconds later). Nobody recorded whether the panel was visible after those restarts, so it has not been seen to repair an incident. The pending test is under "Open test" below.

## What it does
It restarts `plasmashell` after the laptop had no screen for a moment. The machine is an Acer Nitro with Kubuntu 26.04 and Plasma 6.6.7 (6.6.6 when the problem was first seen; updated on 2026-12-11) on Wayland (the system that draws windows on screen). It has the laptop screen `eDP-1` and an external monitor on `HDMI-A-2`. When the session momentarily has no screens at all (the lid is closed or opened, or the external monitor is switched off or changes input), `plasmashell` writes this line to the log: `kde.plasmashell: requesting unexisting screen available rect -1`. It may then not redraw the panel, and a black strip stays where the taskbar should be. The restart makes `plasmashell` draw the panel again. It closes no applications.

The problem was seen three times: on 2026-12-06 at 17:03 (lid closed), on 2026-12-06 at 20:31, and on 2026-12-07 at 07:31 (lid opened; a screenshot confirmed the panel was missing). No crash dump (a file the system saves when a program crashes) exists for these events, so `plasmashell` did not crash; it only stopped drawing.

## How it does it
The script follows the user's journal (the system log) for lines from `plasmashell` that contain the message `requesting unexisting screen available rect`, using `journalctl --user -f -n 0 -o cat _COMM=plasmashell -g '<message>'`. For each matching line it does this:
1. If the last restart was less than 30 seconds ago, it ignores the line (the message repeats many times in one event).
2. It prints "telas sumiram; esperando voltarem" ("the screens vanished; waiting for them to return").
3. It polls every 2 seconds with `kscreen-doctor -o` (a KDE command that lists the screens) until at least one output (screen) shows as `enabled`. Restarting while no screen exists would not help.
4. It waits 4 more seconds, so the screens settle.
5. It prints "reiniciando plasmashell" and runs `systemctl --user restart plasma-plasmashell.service`.

The unit starts after `plasma-plasmashell.service`, is part of the graphical session (`WantedBy=graphical-session.target`, so it starts with the desktop), and restarts itself if the script fails (`Restart=on-failure`, after 5 seconds). The unit is enabled.

### Manual fix and undo
To fix a missing panel by hand: `systemctl --user restart plasma-plasmashell.service`. A screenshot confirmed that this brings the panel back and closes no applications. To switch the watcher off: `systemctl --user disable --now plasma-painel-vigia.service`.

### Open test
KWin (the window manager) refuses to turn off all screens by command ("Disabling all outputs through configuration changes is not allowed"), so the real event cannot be made from a command. The test still to do: unplug the HDMI cable, close the lid for 10 seconds, then open it. Then `journalctl --user -u plasma-painel-vigia -n 5` must show "reiniciando plasmashell", and the panel must be visible. Until this has been done, treat the watcher as untested.

## Where it sits in the pipeline
It belongs to the laptop's own upkeep ([[laptop-setup]]). Like the other fixes, it lives in `~/fixes`, the folder where each laptop fix is kept as a script with a log entry in `~/fixes/LEIAME.md` (Portuguese; entry 2026-12-07). The earlier incident in that log, on 2026-11-19, is a different fault: global shortcuts stopped working after unlocking the screen, and the script `~/fixes/kde-atalhos.sh` fixes it by restarting KWin (described in [[acer-nitro]]). Fixes of this kind are made with the skill [[skill-reparo-kubuntu]].

## Who receives its output
The [[acer-nitro]]: the desktop gets its panel back.
