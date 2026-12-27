# Notes: Project 1, Map what you have

**Goal:** document the network exactly as it is today, before the hEX S changes anything.
**Objectives:** 1.1 OSI, 1.2 appliances, 1.5 media, 1.6 topologies, 2.4 physical installs, 3.1 documentation

Each checkbox below is about one 20-minute session.

- [X] **Discover:** run `./scripts/discover.sh` from a wired machine. Fill in "Addressing" below.
- [X] **AT&T gateway:** log in to its admin page and record its LAN subnet, its DHCP range, and whether anything (IP passthrough, DMZ) points at the Deco.
- [X] **Deco:** in the Deco app, note the mode (router or AP), its subnet, and the client list. Fill in the inventory.
- [X] **Physical layer:** what's plugged into what, the cable types, and the link speeds. Fill in "Physical."
- [ ] **Diagram:** draw it (draw.io or Excalidraw) and save it to `diagrams/current.png`.
- [ ] **OSI pass:** for each box in the diagram, note which layer it works at and why.
- [ ] **Break it once:** point one client at a bogus DNS server (or something similar), troubleshoot it, and log the steps.
- [ ] **Write-up:** copy `templates/WRITEUP.md` to `README.md` and fill it in from these notes.

## Addressing

| Segment | Subnet | Gateway | DHCP by | DNS |
|---|---|---|---|---|
| AT&T LAN | 192.168.1.0/24 | 192.168.1.254 | AT&T gateway | Confirm on re-scan |

**Deco mode:** Access Point (AP) mode — Layer 2 wireless access & mesh backhaul only (no separate subnet or DHCP).
**Double NAT?** No. *(Originally double-NATed on 2026-12-05 with Deco in router mode on `192.168.68.0/22`; shifted Deco to AP mode and moved the unmanaged switch directly to the AT&T gateway between 2026-12-09 and 2026-12-27.)*

## Device inventory

Private IPs (192.168.x.x) are fine to commit. Keep MAC addresses out.
> **Note:** IPs below are from the 2026-12-05 scan (prior to switching Deco to AP mode). Re-run `./scripts/discover.sh` to refresh to `192.168.1.x` (tracked as P2 in `ISSUES.md`).

| Device | Type | Wired / Wi-Fi | Connected to | IP | Notes |
|---|---|---|---|---|---|
| Deco node 1 (main) | Mesh AP | Wired | AT&T gateway | Refresh on re-scan | AP mode (was router mode `.68.1`) |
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
| AV receiver | Media | Wired | Unmanaged switch | 192.168.68.64 | |
| Phone 2 | Phone | Wi-Fi | Deco node 1 | 192.168.68.65 | |
| Desktop 1 | Desktop | Wired | Deco node 3 | 192.168.68.66 | |
| Game console 1 | Console | Wired | Deco node 3 | 192.168.68.67 | Confirmed wired during physical audit |
| Game console 2 | Console | Wired | Unmanaged switch | Confirm on re-scan | Added during physical audit |
| My desktop | Desktop | Wired | Deco node 2 | 192.168.68.69 | Lab workstation |
| NAS | Storage | Wired | Unmanaged switch | 192.168.68.71 | |
| Home server | Server | Wired | Unmanaged switch | 192.168.68.74 | |
| Unmanaged switch | Switch | Wired | AT&T gateway | N/A (L2) | No IP; invisible to nmap scan |
| Deco node 3 | Mesh node | Wi-Fi backhaul | Deco node 1 | 192.168.68.250 | |
| Deco node 2 | Mesh node | Wi-Fi backhaul | Deco node 1 | 192.168.71.249 | Valid in /22; confirm |



## Physical

| Link | Cable / media | Negotiated speed | Notes |
|---|---|---|---|
| ISP → AT&T gateway | Fiber | 1 Gbps symmetric (plan) | Direct fiber into gateway (integrated ONT) |
| AT&T gateway (Port 1) → Deco node 1 (main) | Cat 8 (copper) | 2.5 Gbps | Auto, 1500 MTU; 0 TX/RX errors (759M TX pkts) |
| AT&T gateway (Port 2) → Unmanaged switch | Cat 8 (copper) | 1 Gbps | Auto, 1500 MTU; 0 TX/RX errors (10M TX pkts) |
| Unmanaged switch → NAS | Cat 5e (copper) | Link up (LED on) | Confirm 1 Gbps vs. 100 Mbps via LED/UI |
| Unmanaged switch → Home server | Cat 5e (copper) | Link up (LED on) | Confirm 1 Gbps vs. 100 Mbps via LED/UI |
| Unmanaged switch → AV receiver | Cat 5e (copper) | Link up (LED on) | Confirm 1 Gbps vs. 100 Mbps via LED/UI |
| Unmanaged switch → Game console 2 | Cat 5e (copper) | Link up (LED on) | Confirm 1 Gbps vs. 100 Mbps via LED/UI |
| Deco node 1 (main) ↔ Deco node 2 | Wi-Fi (6 GHz / 5 GHz) | Dynamic (PHY varies) | Client 6 GHz SSID disabled; dedicated 6 GHz backhaul w/ 5 GHz fallback |
| Deco node 2 → My desktop | Cat 8 (copper) | Confirm via `ethtool` | Only wired client on node 2 |
| Deco node 1 (main) ↔ Deco node 3 | Wi-Fi (6 GHz / 5 GHz) | Dynamic (PHY varies) | Client 6 GHz SSID disabled; dedicated 6 GHz backhaul w/ 5 GHz fallback; frees all 3 Ethernet ports |
| Deco node 3 → Desktop 1 | Cat 5e (copper) | Link up | Confirm speed if needed |
| Deco node 3 → Game console 1 | Cat 5e (copper) | Link up | Confirm speed if needed |
| Deco node 3 → Camera NVR | Cat 5e (copper) | Link up | Confirm speed if needed |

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
- Physical walk-through revealed topology shift since 12-09: Deco moved to AP mode, unmanaged switch now uplinks directly to AT&T gateway, eliminating double NAT. Logged P2 issue to re-run `discover.sh` and refresh stale `.68.x` IPs to `192.168.1.0/24`.
- Mapped all physical links and cable categories: fiber into AT&T gateway (1 Gbps sym plan), Cat 8 uplinks (AT&T Port 1 → Deco 1 at 2.5 Gbps, AT&T Port 2 → unmanaged switch at 1 Gbps, Deco 2 → My desktop), Cat 5e to switch clients and all 3 Deco 3 wired clients (`Desktop 1`, `Game console 1`, `Camera NVR`). Confirmed 0 TX/RX errors on AT&T gateway LAN ports, 1500 MTU, and Deco client 6 GHz SSID off (dedicated 6 GHz backhaul with 5 GHz fallback).
- Resolved two-console discrepancy: `Game console 1` is wired on Deco node 3; added `Game console 2` wired on the unmanaged switch.

## Stopped here
Completed Project 1 physical-layer audit and documented the shift to single-NAT (AT&T routing, Deco in AP mode).

## When I come back I will...
Re-run `./scripts/discover.sh` from wired desktop (and check `ethtool` link speed) to refresh stale `.68.x` IPs to `192.168.1.0/24`, then draw `01-baseline/diagrams/current.png` (and build the P2 pre-commit hook).
