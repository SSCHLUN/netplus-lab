---
name: privacy-review
description: >-
  Audit staged changes, working tree files, configs, or postmortems for
  sensitive data and network recon leaks before pushing to GitHub. Use when the
  user asks for a privacy/security review, before a push, or after editing
  inventories, RouterOS configs, or incident write-ups.
---

# Privacy & Recon Minimization Review

Perform an outside-visitor security audit of the repository changes before they
reach the public GitHub remote.

## Steps

1. **Inspect scope:**
   Run `git status --short` and `git diff --staged` (plus `git diff` if nothing
   is staged yet). Confirm no files under `private/`, `*.backup`, or `*.raw.rsc`
   are tracked or staged.

2. **Scan for hard leaks (P1 — block push):**
   - **MAC addresses:** regex `([0-9A-Fa-f]{2}[:-]){5}[0-9A-Fa-f]{2}` or Cisco
     dotted format `([0-9A-Fa-f]{4}\.){2}[0-9A-Fa-f]{4}`.
   - **Public IPv4 / non-documentation IPv6 addresses** (RFC 1918 private IPs
     and well-known public resolvers like `1.1.1.1` / `8.8.8.8` are fine).
   - **Credentials / secrets:** passwords, PSKs, WireGuard private keys, SNMP
     community strings, API tokens, serial numbers, or RouterOS license IDs.
   - **Personal / recon details:**
     - Real personal or family member names.
     - Room names or physical floorplan hints.
     - Exact hardware models for security/surveillance gear (alarm panel,
       cameras, NVR) or uniquely identifying personal devices.
     - Hostnames containing MAC suffixes or owner names.
     - Previously redacted strings accidentally repeated in `incidents/` or
       commit messages.

3. **Check schema & documentation quality (P2/P3):**
   - Verify device inventory tables use generic role names and that
     `Connected to` lists **network uplinks only** (no HDMI/AV links).
   - Verify RouterOS exports in `configs/` are scrubbed (no serials, MACs,
     passphrases, or WAN IPs).
   - Verify diagrams or screenshots (if added) do not expose SSIDs, MACs,
     account numbers, or public IPs.

4. **Report findings:**
   - Group findings by `ISSUES.md` priority (**P1** fix before push, **P2**
     wrong/missing data, **P3** polish).
   - Cite exact file paths and line numbers—**without echoing raw secrets or
     redacted personal strings back unnecessarily**.
   - If clean, state explicitly what was checked and confirm it is safe to push.
