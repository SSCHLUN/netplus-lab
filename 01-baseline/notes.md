# Notes: Project 1, Map what you have

**Goal:** document the network exactly as it is today, before the hEX S changes anything.
**Objectives:** 1.1 OSI, 1.2 appliances, 1.5 media, 1.6 topologies, 2.4 physical installs, 3.1 documentation

Each checkbox below is about one 20-minute session.

- [X] **Discover:** run `./scripts/discover.sh` from a wired machine. Fill in "Addressing" below.
- [X] **AT&T gateway:** log in to its admin page and record its LAN subnet, its DHCP range, and whether anything (IP passthrough, DMZ) points at the Deco.
- [X] **Deco:** in the Deco app, note the mode (router or AP), its subnet, and the client list. Fill in the inventory.
- [ ] **Physical layer:** what's plugged into what, the cable types, and the link speeds. Fill in "Physical."
- [ ] **Diagram:** draw it (draw.io or Excalidraw) and save it to `diagrams/current.png`.
- [ ] **OSI pass:** for each box in the diagram, note which layer it works at and why.
- [ ] **Break it once:** point one client at a bogus DNS server (or something similar), troubleshoot it, and log the steps.
- [ ] **Write-up:** copy `templates/WRITEUP.md` to `README.md` and fill it in from these notes.

## Addressing

| Segment | Subnet | Gateway | DHCP by | DNS |
|---------|--------|---------|---------|-----|
| AT&T LAN | 192.168.1.0/24 | 192.168.1.254 | ATT Fiber Box | 8.8.8.8 |
| Deco LAN | 192.168.68.0/22 | 192.168.68.1 | Deco XE75| 8.8.8.8 |

Double NAT? (Do the first hops in the scan show two private gateways?)
Yes the device is setup in double NAT

## Device inventory

Private IPs (192.168.x.x) are fine to commit. Keep MAC addresses out.

| Device | Type | Wired / Wi-Fi | Connected to | IP | Notes |
|---|---|---|---|---|---|
| Deco node 1 (main) | Mesh router | Wired | AT&T gateway | 192.168.68.1 | Router mode, DHCP for .68.0/22 |
| Phone 1 | Phone | Wi-Fi | Deco node 1 | 192.168.68.51 | |
| Camera NVR | IoT / security | Wired | Deco node 3 | 192.168.68.52 | Security zone |
| Streaming stick | Streaming | Wi-Fi | Deco node 1 | 192.168.68.53 | |
| Smart TV | Streaming | Wi-Fi | Deco node 3 | 192.168.68.54 | |
| Streaming box | Streaming | Wi-Fi | Deco node 1 | 192.168.68.55 | |
| Sprinkler controller | IoT | Wi-Fi | Deco node 2 | 192.168.68.57 | Power-save, ~2.5s latency |
| Alarm panel | IoT / security | Wi-Fi | Deco node 3 | 192.168.68.58 | Security zone |
| Thermostat | IoT | Wi-Fi | Deco node 3 | 192.168.68.59 | |
| Laptop 1 | Laptop | Wi-Fi | Deco node 2 | 192.168.68.62 | |
| Projector | Streaming | Wi-Fi | Deco node 1 | 192.168.68.63 | |
| AV receiver | Media | Wired | Deco node 1 | 192.168.68.64 | |
| Phone 2 | Phone | Wi-Fi | Deco node 1 | 192.168.68.65 | |
| Desktop 1 | Desktop | Wired | Deco node 3 | 192.168.68.66 | |
| Game console | Console | Wi-Fi | Deco node 3 | 192.168.68.67 | |
| My desktop | Desktop | Wired | Deco node 2 | 192.168.68.69 | Lab workstation |
| NAS | Storage | Wired | Deco node 1 | 192.168.68.71 | |
| Home server | Server | Wired | Deco node 1 | 192.168.68.74 | |
| Deco node 3 | Mesh node | Wi-Fi backhaul | Deco node 1 | 192.168.68.250 | |
| Deco node 2 | Mesh node | Wi-Fi backhaul | Deco node 1 | 192.168.71.249 | Valid in /22; confirm |



## Physical

| Link | Cable / media | Negotiated speed | Notes |
|---|---|---|---|
| Gateway → Deco main | Ethernet Cable |  |  |

## Session log
### 2026-12-05
- Ran discover.sh
- Identified a few devices on my network
- I didnt want overlapping SSIDs or unessecary access to the ATT modemn so I disabled all of its 2.4/5.0 GHz broadcasting.
- Learned about version management and the sort of underlying theory behind it.

### 2026-12-06
- Unknown at .57: nmap vendor "Murata", high latency (2.5s)
- Murata = Wi-Fi module maker, not the product. Fixed MAC (not randomized), so likely IoT
- Deco app: client on Deco node 2, hostname "rachio-..." → Rachio sprinkler controller
- Pattern: IoT hostnames often end with the last 3 bytes of the MAC. Useful for other unknowns
- Project 3: Rachio = IoT VLAN, needs internet (cloud-controlled), never needs LAN access
- Next: identify remaining unknowns using hostname/MAC pattern

### 2026-12-07
- Completed handwritten notes of all host found in nmap
- Notated devices on Deco app for clearer identification later down the line.
- Next: Take info from handwritten notes and move them over to the actual inventory list 
- Completed: Device Inventory
- Clearing up device inventory and making names generic to avoid giving someone a public map of my network.
- Creating a ISSUES.md so I can work with Claude better and have more structure with my workflow prioritization.
- Next: Complete all P2 Issues

### 2026-12-08
- Cleaned up the repo and fixed some still water issues in P2.
- Completed all P2 issues.
- Updated some formatting through the documentation and used claude to validate over personal security.
- Updated README so that people can like look around and see my methodology and not worry about acceptable AI use.

### 2026-12-09
- Backed up repo (`--mirror`), rewrote git history with `git filter-repo`, pushed clean history to recreated GitHub repo, and verified fresh clone had zero matches.
- Updated `ISSUES.md` Done commit hashes to match rewritten history (`bd0a86e`).
- Added `incidents/` directory and wrote first blameless postmortem (`947b044`).

### 2026-12-27
- Migrated workflow instructions and skills into `AGENTS.md` and `.agents/skills/` and updated AI disclosure in `README.md`.
- Tightened `incidents/2026-12-08-inventory-exposure.md` with verified timestamps/details and added P2 pre-commit hook task to `ISSUES.md`.

## Stopped here
Migrated workflow setup and wrapped up post-incident cleanup items.

## When I come back I will...
Document physical connections, cable types, and negotiated link speeds for Project 1 (and build the P2 pre-commit secret/MAC hook).
