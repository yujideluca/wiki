---
id: remote-terminal
title: remote-terminal setup (SSH + Tailscale)
aliases: [setup-sudo.sh, phone terminal]
kind: script
project: laptop-setup
status: active
location: remote-terminal:setup-sudo.sh
fed_by: []
feeds: [tailscale]
sources: [remote-terminal:setup-sudo.sh, remote-terminal:tests/setup-sudo-sandbox.sh]
reviewed: 2026-12-14T16:30Z
---

## What it is
`~/dev/remote-terminal/setup-sudo.sh` is a one-time setup script (it can safely be run again) that makes it possible to open the laptop's terminal from the phone. A terminal is the text window where commands are typed; reaching it remotely means Giovanni can run commands on the laptop from anywhere.

## What it does
It installs three things from official sources: an OpenSSH server (the program that accepts [SSH](https://en.wikipedia.org/wiki/Secure_Shell), Secure Shell, encrypted remote logins), [[tailscale]] (a private network between Giovanni's devices) and tmux (a terminal that keeps running when you disconnect). It then locks SSH down: only keys (no passwords), only the user `yuji`, no root login. If given the phone's public key, it authorises the phone.

## How it does it
It is a [Bash](https://www.gnu.org/software/bash/) script that Giovanni runs with administrator rights: `sudo bash ~/dev/remote-terminal/setup-sudo.sh ["ssh-ed25519 … phone"]`. It stops at the first error (`set -euxo pipefail`) and checks the SSH configuration with `sshd -t` before restarting the service, so a typo cannot lock Giovanni out. Since 2026-10-24 it is a GitHub repository (`yujideluca/remote-terminal`, public since 2026-10-25) with a quality gate, continuous integration (CI, automatic checks that run on every push) and the [[pipeline-check]] pre-push check. The script is tested in a throwaway sandbox (`tests/setup-sudo-sandbox.sh`, built on bubblewrap, a Linux tool that fakes a private root folder) where apt, systemctl, sshd and tailscale are stand-ins, so nothing on the real system changes; the test covers a bad key, a good key, a second run and running without administrator rights. Since the review of 2026-12-14 it is stricter: it checks that the SSH drop-in (the small settings file that locks SSH down) holds all four lines (password login off, keyboard-interactive login off, root login off, only the user `yuji`), that `sshd -t` runs before the SSH service is enabled or restarted, that the `tailscaled` service is enabled and that `tailscale up` is called. Of 15 faults planted by hand in a copy of the script (a mutation check, see [[mutation-check]]) the earlier test missed 6 and the new one catches all 15; `setup-sudo.sh` itself did not change.

Because the commands are stand-ins, the test proves only the script's logic, not that a real apt, sshd or Tailscale accepts what it does. A real run on a bare machine (twice in a row, with the real `sshd -T`) is not done and is open as issue 2 (priority P2). The Tailscale repository address in the script contains the Ubuntu release codename `resolute`, so a bare machine of another Ubuntu release may not fit it (a hypothesis, named in issue 2). Issue 3 (P3): a bad key argument is rejected only after the packages are installed, password login is switched off and ssh is restarted, which leaves the machine locked down without any key (seen in the sandbox; on a real machine a hypothesis, not run).

## Where it sits in the pipeline
It is the base of all remote access to the [[acer-nitro]].

## Who receives its output
[[tailscale]] and the SSH service.

## Notes
Historical, written 2026-10-27: Codex is no longer used by Giovanni, so the Codex conversation described in the second paragraph is a record of that day, not a current way of working; the access method itself (Termux and an SSH key) is unaffected.

On 2026-10-27, Termux (the Android terminal app) on the Motorola edge 50 fusion connected to the laptop over the same wireless network. Termux initially had no client key and login failed with `Permission denied (publickey)`. A new Ed25519 key pair was created on that phone; only its public part was added to the laptop's `~/.ssh/authorized_keys`, the list of keys allowed to log in. The private part stays on the phone. The older authorised key was preserved.

After login, `tmux -L codex-status attach-session -t codex-f650038b2a0e` opened the running [[codex]] conversation on the phone. The phone screen and two attached terminal clients confirmed the connection. The session name is specific to that conversation. This check covers local wireless access on that phone; access from another network and the separate Codex pairing feature were not verified.
