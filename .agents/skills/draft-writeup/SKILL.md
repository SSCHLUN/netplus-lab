---
name: draft-writeup
description: >-
  Draft a finished project README.md from raw working notes, scrubbed configs,
  and session logs following templates/WRITEUP.md. Use when the user is ready to
  write up a completed lab project.
---

# Draft Project Write-Up

Turn the author's working notes and lab artifacts into a clean portfolio
write-up while keeping the author's hands-on ownership intact.

## Steps

1. **Gather source material:**
   - Read `templates/WRITEUP.md` for the exact section structure.
   - Read `<NN-project>/notes.md`.
   - Inspect scrubbed configs in `<NN-project>/configs/`, visuals in
     `<NN-project>/diagrams/` and `<NN-project>/screenshots/`, and any relevant
     `private/session-*.log` files.
   - Check `README.md` to confirm the exact project title and Net+ objectives.

2. **Verify completeness before drafting:**
   - Check whether all checkboxes in `<NN-project>/notes.md` (including the
     diagram and "break it once" troubleshooting step) are complete.
   - If critical facts are missing (e.g., negotiated speeds, error output, root
     cause), ask the user or mark clear `<!-- TODO: ... -->` placeholders.
     **Never invent commands, outputs, errors, or lab results.**

3. **Draft `<NN-project>/README.md`:**
   - Follow `templates/WRITEUP.md` headings:
     - **Objectives covered**
     - **What I built** (2–3 sentences + diagram embed if present)
     - **Why** (problem solved on this network)
     - **How it's set up** (key config snippets with 1-line explanations, linking
       to `configs/`)
     - **What broke and how I fixed it** (symptom → what was checked → root
       cause → fix, grounded strictly in real notes/logs)
     - **How I'd explain it in an interview** — **Leave this section as a brief
       prompt/placeholder for the author to write in their own words.** Never
       ghostwrite this section.
   - Keep tone direct, technical, and concise—aligned with the author's existing
     documentation style.

4. **Run privacy check & hand back:**
   - Apply the `privacy-review` skill checks to the drafted `README.md`.
   - Ask the author to edit the draft and write their interview explanation.
   - Once the author finalizes the write-up, remind them to update the project's
     status in root `README.md` to `Written up` and include `Co-Authored-By` on
     the write-up commit if appropriate.
