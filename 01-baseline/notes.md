# Notes: Project 1, Map what you have

**Goal:** document the network exactly as it is today, before the hEX S changes anything.
**Objectives:** 1.1 OSI, 1.2 appliances, 1.5 media, 1.6 topologies, 2.4 physical installs, 3.1 documentation

Each checkbox below is about one 20-minute session.

- [X] **Discover:** run `./scripts/discover.sh` from a wired machine. Fill in "Addressing" below.
- [ ] **AT&T gateway:** log in to its admin page and record its LAN subnet, its DHCP range, and whether anything (IP passthrough, DMZ) points at the Deco.
- [ ] **Deco:** in the Deco app, note the mode (router or AP), its subnet, and the client list. Fill in the inventory.
- [ ] **Physical layer:** what's plugged into what, the cable types, and the link speeds. Fill in "Physical."
- [ ] **Diagram:** draw it (draw.io or Excalidraw) and save it to `diagrams/current.png`.
- [ ] **OSI pass:** for each box in the diagram, note which layer it works at and why.
- [ ] **Break it once:** point one client at a bogus DNS server (or something similar), troubleshoot it, and log the steps.
- [ ] **Write-up:** copy `templates/WRITEUP.md` to `README.md` and fill it in from these notes.

## Addressing

| Segment | Subnet | Gateway | DHCP by | DNS |
|---------|--------|---------|---------|-----|
| AT&T LAN | 192.168.1.0/244 | X | ATT Fiber Box | X |
| Deco LAN | 192.168.68.0/22 | 192.168.68.1 | Deco XE75| 8.8.8.8 |

Double NAT? (Do the first hops in the scan show two private gateways?)
Yes the device is setup in double NAT

## Device inventory

Private IPs (192.168.x.x) are fine to commit. Keep MAC addresses out.

| Device | Type | Wired / Wi-Fi | Connected to | IP | Notes |
|---|---|---|---|---|---
| TP-Link Systems | Deco node | Wired | Main Desktop | 192.168.68.1 |  
| Amazon Technologies | Smart Stick | Wired | AV receiver | 192.168.68.52 | 
| Alarm vendor | Security Panel | Wireless | Deco node 3 | 192.168.68.53 |
|

## Physical

| Link | Cable / media | Negotiated speed | Notes |
|---|---|---|---|
| Gateway → Deco main |  |  |  |

## Session log
### 2026-12-05
- Ran discover.sh
- Identified a few devices on my network
- Removed Wifi broadcasting from my att modemn/router
- Learned about version management and the sort of underlying theory behind it.

### 2026-12-06
- Completed addressing table for clearer device relationship


## Stopped here
