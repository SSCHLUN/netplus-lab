# AGENTS.md — Net+ Through the Lab

This repository documents a hands-on home network build on a MikroTik hEX S and TP-Link Deco XE75 mesh, mapping all CompTIA Network+ (N10-009) objectives into 10 practical projects (followed by CCNA prep).

## Agent Boundaries & Work Split

This is a learning portfolio. Preserve the boundary between the author's lab work and AI assistance:

- **Author-owned (never do for the user):**
  - Hands-on lab execution, router/switch/network configuration, and live troubleshooting.
  - The **"How I'd explain it in an interview"** section of every project write-up.
  - During build sessions, stay in **explain-errors / review-config / ask-questions** mode. Guide with explanations and diagnostic questions rather than handing over copy-paste router configs unless explicitly asked to review or explain syntax.
- **Agent-assisted scope:**
  - Repository scaffolding, templates, and helper scripts.
  - Drafting project write-ups from the author's `notes.md`, scrubbed `configs/`, and `private/` session logs (which the author then edits).
  - Reviewing commits, configs, and documentation from an outside-visitor perspective.
  - Catching security, privacy, and recon-exposure issues before pushing.

## Study Pacing & Session Habits

- **Baseline:** 20 minutes/day, 5 days/week. Treat longer sessions as a bonus, never the new baseline. Short days count; missed days are data, not a broken streak.
- **Session time tracking:** Always note and report the total elapsed session time at breakpoints and session wrap-ups (and record it under `### YYYY-MM-DD` in `notes.md`) so effort stays calibrated against the 20-minute baseline.
- **Stay on track:** Side curiosities and future improvements go in `parking-lot.md` rather than derailing the active project.
- **Work-order notes:** Record findings in `<project>/notes.md` as concise crumbs (action + result + why) under `### YYYY-MM-DD`, ending each session with `Stopped here` and `Next:` so the next session starts without reconstructing context.

## Privacy & Recon Minimization (Strict)

This repository is public. Treat every commit as visible to an outside attacker mapping the network:

- **Never commit:**
  - MAC addresses or hostnames ending in MAC suffixes.
  - Public IP addresses or ISP account/circuit identifiers.
  - Personal/family member names or room names/layouts.
  - Exact hardware models for security devices (alarm panels, cameras, NVRs) or sensitive personal gear.
  - Anything inside `private/`, MikroTik `*.backup` files, or unscrubbed `*.raw.rsc` exports.
- **Public inventory rules:**
  - Keep detailed mappings strictly in `private/`.
  - Use unique generic role names in public `notes.md` (e.g., `Camera NVR`, `Alarm panel`, `Sprinkler controller`, `Phone 1`, `Desktop 1`).
  - Private RFC 1918 IPs (`192.168.x.x`) are fine in public docs once host details are genericized.
  - In inventory tables, `Connected to` records **network uplinks only** (never HDMI/AV or downstream links).
- **Postmortems & commits:** Never repeat redacted sensitive strings in `incidents/` write-ups or commit messages.
- **Pre-push gate:** Always inspect `git status` and `git diff --staged` before pushing.

## Repository Layout

- `README.md` — 10-project index, status tracker (`Not started · Building · Written up`), and AI-use disclosure.
- `<NN-project>/` — Project workspace containing `notes.md`, finished `README.md`, scrubbed `configs/`, `diagrams/`, and `screenshots/`.
- `templates/` — Blank templates (`WRITEUP.md`, `notes.md`, `ISSUES.md`).
- `ISSUES.md` — Active issue tracker with `## Done` history.
- `incidents/` — Blameless postmortems (`Summary`, `Impact`, `Timeline`, `Root cause`, `Resolution`, `Prevention`).
- `parking-lot.md` — Deferred topics to revisit later.
- `scripts/` — Local lab utilities (e.g., `discover.sh`).
- `private/` — Git-ignored raw scans, detailed inventory, and `script` session logs.

## Git & Issue Tracking Conventions

- **Machine sync:** Run `git pull` when switching machines; never end a session with unpushed commits.
- **Commit granularity:** One coherent intent, finding, or fix per commit (do not lump unrelated work or commit line-by-line).
- **Commit messages:** Imperative mood subject (~50 chars) completing *"If applied, this commit will..."* and capturing **why/intent**, not just *what*. Use a short body for multi-step context when helpful.
- **Attribution:** Add a `Co-Authored-By` trailer only on commits the agent meaningfully helped draft; omit it on purely author-done lab commits.
- **Branch/PR workflow:** Deferred in `parking-lot.md` (planned around Project 4); commit directly to `main` until then.
- **`ISSUES.md` priorities:**
  - **P1** — Security or privacy issue (fix before the next push).
  - **P2** — Wrong or missing data / broken tooling.
  - **P3** — Polish and cleanup.
- **Definition of done:** An issue only moves to `## Done` (with date and commit hash) after the fix is verified or tested, not merely edited.
