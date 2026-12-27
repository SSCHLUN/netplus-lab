# Notes: Project 1, Map what you have

**Goal:** document the network exactly as it is today, before the hEX S changes anything.
**Objectives:** 1.1 OSI, 1.2 appliances, 1.5 media, 1.6 topologies, 2.4 physical installs, 3.1 documentation

Each checkbox below is about one 20-minute session.

- [X] **Discover:** run `./scripts/discover.sh` from a wired machine. Fill in "Addressing" below.
- [X] **AT&T gateway:** log in to its admin page and record its LAN subnet, its DHCP range, and whether anything (IP passthrough, DMZ) points at the Deco.
- [X] **Deco:** in the Deco app, note the mode (router or AP), its subnet, and the client list. Fill in the inventory.
- [X] **Physical layer:** what's plugged into what, the cable types, and the link speeds. Fill in "Physical."
- [ ] **Diagram:** draw it (draw.io or Excalidraw) and save it to `diagrams/current.png`.
- [X] **OSI pass:** for each box in the diagram, note which layer it works at and why.
- [ ] **Break it once:** point one client at a bogus DNS server (or something similar), troubleshoot it, and log the steps.
- [ ] **Write-up:** copy `templates/WRITEUP.md` to `README.md` and fill it in from these notes.

## Addressing

| Segment | Subnet | Gateway | DHCP by | DNS |
|---|---|---|---|---|
| AT&T LAN | 192.168.1.0/24 | 192.168.1.254 | AT&T gateway | 192.168.1.254 (plus IPv6 via gateway) |

**Deco mode:** Access Point (AP) mode — Layer 2 wireless access & mesh backhaul only (no separate subnet or DHCP).
**Double NAT?** No — confirmed via `tracepath` on 2026-12-27 (hop 1 is `192.168.1.254`, hop 2 is public ISP). *(Originally double-NATed on 2026-12-05 with Deco in router mode on `192.168.68.0/22`.)*
**IPv6 note:** ISP delegates native global IPv6 (`/64` SLAAC + `/128` DHCPv6) — revisit in Project 7.

## Device inventory

Private IPs (192.168.x.x) are fine to commit. Keep MAC addresses out.
*(Refreshed from 2026-12-27 scan; a few offline/unidentified hosts marked TBD.)*

| Device | Type | Wired / Wi-Fi | Connected to | IP | Notes |
|---|---|---|---|---|---|
| AT&T gateway | Gateway / router | Wired | ISP (fiber) | 192.168.1.254 | Single NAT, DHCP & DNS |
| Unmanaged switch | Switch | Wired | AT&T gateway | N/A (L2) | No IP; invisible to nmap scan |
| Deco node 1 (main) | Mesh AP | Wired | AT&T gateway | 192.168.1.92 | AP mode (Port 1, 2.5 Gbps) |
| Deco node 2 | Mesh AP | Wi-Fi backhaul | Deco node 1 | 192.168.1.98 | AP mode |
| Deco node 3 | Mesh AP | Wi-Fi backhaul | Deco node 1 | 192.168.1.100 | AP mode |
| Phone 1 | Phone | Wi-Fi | Deco node 1 | TBD (randomized MAC?) | Likely `.99` or `.129` in 12-27 scan |
| Camera NVR | IoT / security | Wired | Deco node 3 | 192.168.1.101 | Security zone |
| Streaming stick | Streaming | Wi-Fi | Deco node 1 | 192.168.1.95 | |
| Smart TV | Streaming | Wi-Fi | Deco node 3 | 192.168.1.114 | |
| Streaming box | Streaming | Wi-Fi | Deco node 1 | 192.168.1.93 | |
| Sprinkler controller | IoT | Wi-Fi | Deco node 2 | 192.168.1.128 | Power-save |
| Alarm panel | IoT / security | Wi-Fi | Deco node 3 | 192.168.1.104 | Security zone |
| Thermostat | IoT | Wi-Fi | Deco node 3 | 192.168.1.103 | |
| Laptop 1 | Laptop | Wi-Fi | Deco node 2 | 192.168.1.122 | |
| My laptop | Laptop | Wi-Fi | Deco mesh | 192.168.1.118 | Lab laptop |
| Projector | Streaming | Wi-Fi | Deco node 1 | 192.168.1.108 | |
| AV receiver | Media | Wired | Unmanaged switch | Offline (12-27 scan) | |
| Phone 2 | Phone | Wi-Fi | Deco node 1 | 192.168.1.121 | |
| Desktop 1 | Desktop | Wired | Deco node 3 | 192.168.1.106 | Seen in `ip neigh` (blocked nmap ping) |
| Game console 1 | Console | Wired | Deco node 3 | 192.168.1.110 | Switched Wi-Fi → Wired (new Ethernet NIC MAC) |
| Game console 2 | Console | Wired | Unmanaged switch | 192.168.1.116 | Added during physical audit |
| My desktop | Desktop | Wired | Deco node 2 | Offline (12-27 scan) | Lab workstation |
| NAS | Storage | Wired | Unmanaged switch | 192.168.1.115 | |
| Home server | Server | Wired | Unmanaged switch | Offline (12-27 scan) | |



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

## OSI pass

| Box / Component | OSI Layer(s) | Why |
|---|---|---|
| Fiber, Cat 8 / Cat 5e copper, 5/6 GHz RF | L1 (Physical) | Media only — carries raw bits as light pulses, electrical voltages, or RF waves (no MAC/IP/port awareness) |
| Unmanaged switch | L1–L2 (Physical, Data Link) | Wired copper ports & link negotiation (L1); reads destination MAC addresses on Ethernet frames and forwards via MAC table (L2). No IP / no L3 routing |
| Deco XE75 Pro nodes (AP mode) | L1–L2 data plane (L3–L7 management plane) | Bridges 802.11 Wi-Fi frames ↔ 802.3 Ethernet frames by MAC inside one broadcast domain (not an L3 hop in `tracepath`). Holds management IPs (`.92`, `.98`, `.100`) strictly for app control & firmware updates *(previously L3 router/NAT on `.68.0/22` in Router mode)* |
| AT&T gateway (`192.168.1.254`) | L1–L7 (all-in-one residential gateway) | Fiber ONT + Ethernet ports (L1); 4-port LAN switch + ARP (L2); IPv4/IPv6 routing & Hop 1 gateway (L3); stateful firewall + PAT/NAT port translation + TCP/UDP (L4); admin/TLS session & encryption (L5–L6); DHCP, DNS proxy, HTTP/HTTPS admin UI (L7) |
| End hosts (`NAS`, `My laptop`, `Camera NVR`, etc.) | L1–L7 (full stack) | Full encapsulation/decapsulation: NIC copper/Wi-Fi signaling (L1), Ethernet/802.11 framing & MACs (L2), IPv4/IPv6 addressing (L3), TCP/UDP ports (L4), session state & TLS/formatting (L5–L6), apps like SMB, web UIs, and browsers (L7) |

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

### 2026-12-27 (~90 min)
- Migrated workflow instructions and skills into `AGENTS.md` and `.agents/skills/` and updated AI disclosure in `README.md`.
- Tightened `incidents/2026-12-08-inventory-exposure.md` with verified timestamps/details and added P2 pre-commit hook task to `ISSUES.md`.
- Physical walk-through revealed topology shift since 12-09: Deco moved to AP mode, unmanaged switch now uplinks directly to AT&T gateway, eliminating double NAT. Logged P2 issue to re-run `discover.sh` and refresh stale `.68.x` IPs to `192.168.1.0/24`.
- Mapped all physical links and cable categories: fiber into AT&T gateway (1 Gbps sym plan), Cat 8 uplinks (AT&T Port 1 → Deco 1 at 2.5 Gbps, AT&T Port 2 → unmanaged switch at 1 Gbps, Deco 2 → My desktop), Cat 5e to switch clients and all 3 Deco 3 wired clients (`Desktop 1`, `Game console 1`, `Camera NVR`). Confirmed 0 TX/RX errors on AT&T gateway LAN ports, 1500 MTU, and Deco client 6 GHz SSID off (dedicated 6 GHz backhaul with 5 GHz fallback).
- Resolved two-console discrepancy: `Game console 1` is wired on Deco node 3; added `Game console 2` wired on the unmanaged switch.
- Re-ran `discover.sh` (`2026-12-27_1254`): verified single NAT via `tracepath` (hop 1 `192.168.1.254`, hop 2 public ISP), confirmed gateway DNS proxy + native IPv6 delegation, and cross-referenced MACs from 12-05 to update inventory IPs to `192.168.1.0/24`. Notable finds: `Desktop 1` (`.106`) appeared in `ip neigh` despite missing `nmap`, and `Game console 1` (`.110`) now shows its wired Ethernet NIC MAC instead of its 12-05 Wi-Fi MAC.
- Noted `Home server` / `My desktop` may be offline or stranded on old static `192.168.68.x` configs after moving Deco to AP mode (`NAS` grabbed `.1.115` via DHCP). Any temporary DHCP reservations now belong on the AT&T gateway (not Deco AP mode), with permanent reservations planned for Project 2 on the hEX S.
- Completed Project 1 OSI pass across all network components (media L1, unmanaged switch L1–L2, Deco APs L1–L2 data plane vs. L3–L7 management plane, AT&T gateway L1–L7, end hosts full L1–L7 stack).

## Stopped here
Completed Project 1 discovery refresh (`192.168.1.0/24`), physical-layer audit, and OSI pass.

## When I come back I will...
Draw `01-baseline/diagrams/current.png`, run the Project 1 "Break it once" DNS troubleshooting exercise, or build the P2 pre-commit secret/MAC hook.
