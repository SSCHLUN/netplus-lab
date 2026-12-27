---
name: session-wrapup
description: >-
  Close out a netplus-lab study or documentation session cleanly: update
  notes.md session logs and handoff lines, reconcile ISSUES.md, review staged
  diffs, draft clean commits, and push. Use when the user says they are wrapping
  up, ending a session, or ready to commit and push.
---

# End-of-Session Wrap-Up

Close out the session cleanly so the next 20-minute session starts immediately
without reconstructing context.

## Steps

1. **Update `<NN-project>/notes.md`:**
   - Under `## Session log`, add or update today's `### YYYY-MM-DD` heading with
     the total elapsed session duration (e.g., `### YYYY-MM-DD (~35 min)`) and
     concise work-order bullets (action + result + why, including diagnostic
     methods used).
   - Report the elapsed session time explicitly to the user in the wrap-up
     summary (and at natural breakpoints during longer sessions) so pacing
     stays calibrated against the 20-minute baseline.
   - Update `## Stopped here` and `## When I come back I will...` (or `Next:`)
     with one concrete starting step for next time.
   - Check off any completed session checkboxes.

2. **Reconcile `ISSUES.md` and `parking-lot.md`:**
   - Move resolved issues to `## Done` (with date and commit hash) **only if
     verified/tested**.
   - Add any newly discovered issues with the right priority (**P1** security/
     privacy, **P2** wrong/missing data, **P3** polish).
   - Park any side ideas from the session in `parking-lot.md`.

3. **Review git state & privacy:**
   - Run `git status` and `git diff` (or `git diff --staged`).
   - Run through the `privacy-review` checklist to ensure no MACs, public IPs,
     personal/family names, security hardware models, room names, or `private/`
     files are being committed.

4. **Prepare commits:**
   - Group changes into one coherent intent per commit.
   - Draft imperative-mood commit subjects (~50 chars) explaining *why*, not
     just *what*.
   - Include a `Co-Authored-By` trailer only on commits where the agent
     meaningfully assisted with drafting/scaffolding; omit it on purely
     author-done lab commits.

5. **Closeout reminders:**
   - Remind the user to type `exit` if a `script -a private/session-YYYY-MM-DD.log`
     recording is running.
   - Ensure all commits are pushed (`git push`) so desktop and laptop stay in
     sync.
