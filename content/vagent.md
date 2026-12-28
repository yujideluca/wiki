---
id: vagent
title: VAgent (Valid Certificadora, under Wine)
aliases: [VAgent, Valid Agent Server, vagent-valid]
kind: program
project: laptop-setup
status: active
location: home:.local/share/wineprefixes/vagent
fed_by: []
feeds: []
sources: [home:.local/share/applications/vagent-valid.desktop, home:.local/bin/vagent-valid]
reviewed: 2026-12-28T19:56Z
---

## What it is
VAgent is a small program from Valid Certificadora (a company that issues digital certificates, the files or devices that prove who a person is online). It runs in the background on a person's computer so that the company's certificate issuance can talk to that computer. It is made only for Windows. On the laptop ([[acer-nitro]]) version 2.0.5 was installed on 2026-12-28 under [Wine](https://www.winehq.org/) 10.0, a program that runs Windows programs on [Linux](https://en.wikipedia.org/wiki/Linux). On 2026-12-28 Giovanni's e-CNPJ A1 certificate (a Brazilian digital certificate for a company, identified by its CNPJ, the national company registration number; A1 means it is kept as a file) was issued through Valid's web page in the Chrome browser on Linux, with VAgent under Wine.

## Architecture
### Context
person g: Giovanni — starts the agent from the application menu | [[giovanni]]
external web: Valid web page — certificate issuance in the browser
system v: VAgent under Wine — local agent on the laptop

g -starts-> v
web -calls-> v

### Containers
person g: Giovanni | [[giovanni]]
external web: Valid web page
container l: Menu launcher — the file vagent-valid.desktop, runs a start script
container a: vagent.exe — the agent, listens on port 22501
store p: Wine prefix — the separate Windows folder tree of this program

g -clicks-> l
l -starts-> a
a -is installed in-> p
web -connects to-> a

## What it does
It listens on port 22501 (a port is a numbered door for network connections) and speaks HTTPS (Hypertext Transfer Protocol Secure, encrypted web traffic) and WebSocket (a connection that stays open so both sides can send messages). The program comes with libraries for fingerprint readers.

What was verified:
- on 2026-12-28, a start of the menu entry with `kioclient exec` (a command of the KDE desktop that opens an entry), followed by a real `getVersion` request over the WebSocket;
- a certificate issuance: the agent's log shows key generation (creating the certificate's secret key), signing and binding (attaching the issued certificate to that key), Valid sent the issuance confirmation, and a password-protected `.pfx` file (a file that holds a certificate together with its key) was written to `~/Desktop`.

What is not proven:
- a start from KRunner (the search and launch bar of the KDE desktop) and how the notification looks; neither was observed;
- that fingerprint readers or a USB token (a plug-in device that holds a certificate) work under Wine; both remain untested.

The Chrome browser needs two settings, otherwise Valid's page says that the WebSocket component is not installed:
- for the site `ar-icp-brasil.validcertificadora.com.br`, the permission for apps on this device (loopback network, that is, connections to the computer itself) set to allow;
- the certificate of `https://127.0.0.1:22501` (the agent's address on the laptop itself) accepted.

## How it does it
It has its own Wine prefix (a folder that acts as a separate Windows installation, so this program does not share settings with other Windows programs): `~/.local/share/wineprefixes/vagent`, where `~` is Giovanni's home folder. The menu launcher `~/.local/share/applications/vagent-valid.desktop` runs only the script `~/.local/bin/vagent-valid`. The script:
- sets `WINEPREFIX` (which prefix Wine uses), `WINEPATH` (the folders where Wine looks for programs) and the working folder, so that `vagent.exe` finds `vcrypto.exe` (another program file of VAgent);
- if the agent is already running, shows a desktop notification saying so and does not start a second copy (a second copy exits because port 22501 is taken);
- otherwise starts `vagent.exe` and shows a notification when it has started.

It does not start by itself on Linux: there is no autostart entry.

The port accepts connections on all network interfaces, not only from the laptop itself. The laptop's firewall, `ufw` (the program that blocks unwanted incoming connections), is active.

To remove it, delete the prefix folder and the `.desktop` file.

## Where it sits in the pipeline
It is one of the things installed on the laptop, described in [[laptop-setup]].

## Who receives its output
It answers Valid's certificate issuance page in the browser. The issued certificate file goes to [[giovanni]].
