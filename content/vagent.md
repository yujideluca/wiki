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
sources: [home:.local/share/applications/vagent-valid.desktop]
reviewed: 2026-12-28T19:34Z
---

## What it is
VAgent is a small program from Valid Certificadora (a company that issues digital certificates, the files or devices that prove who a person is online). It runs in the background on a person's computer so that the company's certificate issuance can talk to that computer. It is made only for Windows. On the laptop ([[acer-nitro]]) version 2.0.5 was installed on 2026-12-28 under [Wine](https://www.winehq.org/) 10.0, a program that runs Windows programs on [Linux](https://en.wikipedia.org/wiki/Linux). Whether Valid's web page can use it here is not proven.

## Architecture
### Context
person g: Giovanni — starts the agent from the application menu | [[giovanni]]
external web: Valid web page — certificate issuance in the browser
system v: VAgent under Wine — local agent on the laptop

g -starts-> v
web -is meant to call-> v

### Containers
person g: Giovanni | [[giovanni]]
external web: Valid web page
container l: Menu launcher — the file vagent-valid.desktop
container a: vagent.exe — the agent, listens on port 22501
store p: Wine prefix — the separate Windows folder tree of this program

g -clicks-> l
l -starts-> a
a -is installed in-> p
web -is meant to connect to-> a

## What it does
It listens on port 22501 (a port is a numbered door for network connections) and speaks HTTPS (Hypertext Transfer Protocol Secure, encrypted web traffic) and WebSocket (a connection that stays open so both sides can send messages). The program comes with libraries for fingerprint readers.

What was verified: a real start through the menu launcher, and the port listening.

What is not proven:
- that the Valid web page can use it. The browser rejects the agent's certificate with the message "unknown certificate", and no browser trust setting was changed.
- that fingerprint readers, a smart card or a USB token (a plug-in device that holds a certificate) work under Wine. The service that Linux uses to reach smart cards, `pcscd`, is not running.

## How it does it
It has its own Wine prefix (a folder that acts as a separate Windows installation, so this program does not share settings with other Windows programs): `~/.local/share/wineprefixes/vagent`, where `~` is Giovanni's home folder. The menu launcher `~/.local/share/applications/vagent-valid.desktop` starts `vagent.exe` inside that prefix. It does not start by itself on Linux: there is no autostart entry.

The port accepts connections on all network interfaces, not only from the laptop itself. The laptop's firewall, `ufw` (the program that blocks unwanted incoming connections), is active.

To remove it, delete the prefix folder and the `.desktop` file.

## Where it sits in the pipeline
It is one of the things installed on the laptop, described in [[laptop-setup]].

## Who receives its output
It is meant to answer Valid's certificate issuance page in the browser; that has not been shown to work.
