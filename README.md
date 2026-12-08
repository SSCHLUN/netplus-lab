# Net+ Through the Lab
Sec+ certified, studying for Network+ and CCNA. This repo documents a segmented home network I'm building from scratch on a MikroTik hEX S, one Net+ objective at a time, as projects instead of a course. Each project folder has the config, a diagram, what broke, and how I fixed it.

> Lab work and configs are my own. Write-ups are drafted with Claude from my working notes, then edited by me.

Learning CompTIA Network+ (N10-009) by building and documenting a segmented home network on a MikroTik hEX S, instead of working through a course. Each project folder has the config, a diagram, what broke, and how I fixed it.

## Network at a glance

_Current:_ AT&T gateway → Deco XE75 Pro mesh → all devices.
_Target:_ AT&T gateway → MikroTik hEX S (routing, VLANs, firewall) → Deco in AP mode.

<!-- Add diagrams/current.png here once project 1 is done -->

## Projects

| # | Project | Objectives | Status |
|---|---------|------------|--------|
| 1 | [Map what you have](01-baseline/) | 1.1, 1.2, 1.5, 1.6, 2.4, 3.1 | Building |
| 2 | hEX S takes over | 1.4, 2.1, 2.3, 3.4 | Not started |
| 3 | VLANs and a subnet plan | 1.7, 2.2, 2.3 | Not started |
| 4 | Firewall between zones | 1.4, 3.5, 4.1, 4.3 | Not started |
| 5 | Remote access (WireGuard) | 1.3, 3.5, 4.1 | Not started |
| 6 | Monitoring | 3.2, 5.4 | Not started |
| 7 | IPv6 | 1.4, 3.4 | Not started |
| 8 | Backup and recovery | 3.1, 3.3 | Not started |
| 9 | Config as code | 1.8, 3.1 | Not started |
| 10 | Break-and-fix lab | 4.2, 5.1–5.5 | Not started |

Status values: Not started · Building · Written up

## How each project is documented

- `notes.md` holds raw notes taken while working: commands, errors, dead ends.
- `README.md` is the finished write-up, following [templates/WRITEUP.md](templates/WRITEUP.md).
- `configs/` holds scrubbed RouterOS `/export` output.
- `diagrams/` and `screenshots/` hold the visuals.

Raw scans and anything with real MACs, IPs, or hostnames go in `private/`, which is git-ignored.
