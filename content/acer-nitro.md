---
id: acer-nitro
title: The laptop (Acer Nitro, yuji-nitro)
aliases: [laptop, yuji-nitro, Kubuntu]
kind: external
project: laptop-setup
status: active
fed_by: [plasma-panel-watcher]
feeds: [machine-bootstrap, claude-scratch-review]
reviewed: 2026-12-26T23:49Z
---

## What it is
This is Giovanni's laptop: an Acer Nitro with an Nvidia graphics card, running [Kubuntu](https://kubuntu.org/) (a version of the [Linux](https://en.wikipedia.org/wiki/Linux) operating system with the KDE Plasma desktop). On the network it is called `yuji-nitro`. Almost everything in this wiki lives on it: the project folders in `~/dev` (the `~` means Giovanni's home folder), the Claude programs, and the web server of this wiki.

Checked on 2026-11-05: the system is Ubuntu 26.04.1 LTS with kernel 7.0.0-38-generic, and the desktop is KDE Plasma 6.6.6 in a Wayland session.

## What it does
It is the machine where the work happens. It runs [[claude-code]] (the AI assistant that writes the code), the always-on [[claude-assistant]], the builds and tests of every project, and the server of this wiki ([[wiki-service]]). When the laptop is off or asleep, none of these run, so this wiki is unreachable then.

## How it does it
The user account has "linger" switched on. Normally a user's background programs stop when they log out; with linger they keep running without anyone logged in, which is what lets the services above start at boot. Problems with the laptop itself (screen, drivers, sound, network) are handled with the skill [[skill-reparo-kubuntu]], and each fix is made permanent so it survives a restart. The desktop runs on [Wayland](https://wayland.freedesktop.org/) (the system that draws windows on screen) with Plasma 6 and four virtual desktops (separate work areas). Win+1…4 switch to a desktop, and Win+Shift+1…4 send the focused window to it. On Giovanni's Brazilian keyboard layout the second set must be saved as Win+!, Win+@, Win+# and Win+$, because Shift+1…4 types those symbols; they live in KDE's file `~/.config/kglobalshortcutsrc`.

On Wayland the program that reacts to these shortcuts (KDE's global shortcut service) runs inside KWin, the window manager (the program that draws and arranges the windows). On 2026-11-19, when the laptop was opened and unlocked, Alt+Tab and every Windows-key shortcut stopped working. Before that the lid had been closed for about 12 hours without the laptop going to sleep, and the screen had been locked for about 11.5 hours. The key itself still reached Linux. The cause is not known: the logs show no KWin error, no crash, no recent update to KWin or Plasma, and no virtual input device. Restarting the desktop shell (`plasmashell`) did not help, and neither did telling KWin to reload its settings. Restarting KWin did (`kwin_wayland --replace`, run by the script `~/fixes/kde-atalhos.sh`), but programs such as Chrome and the Claude app may close when it runs. Commands for the older X11 display system (`plasma-kwin_x11`, `kwin_x11 --replace`) do not help in a Wayland session; they only fail. The timeline and the full diagnosis are in `~/fixes/LEIAME.md`.

A second desktop fault, on 2026-12-06 and 2026-12-07: when the session momentarily has no screen (lid closed or opened, external monitor off), the taskbar can stay black until `plasmashell` is restarted. A watcher service restarts it by itself; see [[plasma-panel-watcher]]. It is not yet proven on a real event.

The laptop has 23 GB of RAM (the fast working memory) and two SSDs (solid-state drives). The main 1 TB one holds the system, `~/dev` and most Steam games. The second 512 GB one (`/dev/nvme0n1p1` or `/dev/nvme1n1p1`: the number can change from one start to the next) is mounted at every boot at `/run/media/yuji/c202ac7d-57a0-4474-9091-b25ed7af6220` through a line in `/etc/fstab` (the list of drives mounted at boot), added on 2026-11-08 with the option `nofail`, so the laptop still starts if that drive is missing; the previous file is kept as `/etc/fstab.bak-2026-11-08`. On 2026-11-08 the main drive was 94% full, and Giovanni's films and series were moved to the second drive to free space: `Media/Videos` and `Media/Anime` on that drive. `~/Anime` is now a shortcut (a symbolic link: a small file that points to another folder) to the moved Anime folder, and `~/Videos` holds two shortcuts, "Videos (second drive)" and "Anime (second drive)". Steam (installed as a snap, a sandboxed package that may only reach other drives through its `removable-media` permission, which is on) has a second game library at `SteamLibrary` on that drive, for new games. Some video files were unfinished downloads that are mostly empty space; copying them filled the empty parts with zeros, and `fallocate --dig-holes` (a command that gives empty parts back to the disk) shrank them again. `/tmp` is a "tmpfs", a folder kept in RAM, capped at about 11.6 GB, so Claude's scratch files there use memory; the job [[claude-scratch-review]] moves or deletes old ones. Since 2026-11-05 the swap (disk space used as overflow memory) is one file, `/swapfile`, of 30 GB on the main SSD, with swappiness 30 (how readily the system moves idle memory to swap; the default is 60). It replaced a 512 MB file that was full. The script that made the change is `~/setup-swap-30g.sh` and it needs `sudo`.

The Nvidia graphics driver has two halves that must have the same version: a part loaded into the kernel (the core of the operating system) when the laptop starts, and the programs and libraries that games use. The automatic security updates (`unattended-upgrades`) can replace the second half while the laptop is running, but the first half only changes at a restart. Between 2026-12-05 and 2026-12-11 the two halves differed (libraries 595.112.07, kernel part 595.99.02, no restart since 2026-11-27): `nvidia-smi` failed, [Vulkan](https://en.wikipedia.org/wiki/Vulkan) (the graphics interface that Steam games use) no longer saw the Nvidia card, and the game The Bazaar closed at start with every version of Proton (the layer that runs Windows games on Linux). Restarting the laptop on 2026-12-11 fixed it; the game was then started in Steam and ran on the Nvidia card. To check: `cat /proc/driver/nvidia/version` and `nvidia-smi` must show the same version number. The note with the details is in `~/fixes/LEIAME.md`.

Wi-Fi: the wireless card is a MediaTek MT7921. On 2026-12-26 its power saving was switched off, because connections had been unstable (the system log shows "connection to AP lost", AP meaning the wireless access point). Two settings files do this: `/etc/NetworkManager/conf.d/zz-wifi-powersave-off.conf` (the card no longer sleeps between data packets; active at once) and `/etc/modprobe.d/mt7921e-aspm.conf` (the card's connection inside the laptop, PCIe, no longer saves power, a feature called ASPM; active only after a restart). Whether this makes the Wi-Fi stable is not yet proven. One network, MedMais, accepts the password but still gives the laptop no network address: seven requests were sent and no reply was seen, while a phone connects there. The notes and how to undo the change are in `~/fixes/LEIAME.md`.

One Windows program is installed under Wine (a program that runs Windows programs on Linux): [[vagent]], the local agent of a certificate company.

Heavy programs started by Claude sessions share the 12 processor threads through the script [[cpu-run]].

## Where it sits in the pipeline
The "pipeline" in this wiki is the chain of steps work passes through. The laptop is the ground floor under all of it: the project [[laptop-setup]] describes what is installed on it, and everything else runs on top. The tool [[machine-bootstrap]] records this laptop's setup so it can be rebuilt after a reinstall.

## Who receives its output
Every Claude instance that runs locally (see [[claude-code]] and [[remote-assistant]]), and every project that is built on it.
