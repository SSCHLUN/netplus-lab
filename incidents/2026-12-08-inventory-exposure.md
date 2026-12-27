# Incident: device inventory exposed in public repo

**Date:** 2026-12-07 (resolved 2026-12-09) · **Severity:** Low · **Status:** Resolved

## Summary
An initial public inventory commit exposed identifiable home network details for ~7–8 minutes in the active branch files and for ~2 days in Git commit history. Current files were genericized immediately, and commit history was later scrubbed with `git filter-repo` and pushed to a recreated GitHub repository so old commits could no longer be referenced.

## Impact
Three categories of sensitive recon data were exposed in a public repository:
- Household/family member device ownership
- Exact hardware models for security and media devices
- Physical room layout mapped to network nodes

Combined with private IP assignments, this gave an outside observer a logical map of devices and their relative connections.

## Timeline
- 12-07 11:22 — Detailed inventory committed and pushed
- 12-07 ~11:25 — Exposure identified during review
- 12-07 11:30 — Active inventory files replaced with generic role names (`f1a69b0`)
- 12-09 08:40 — Local bare mirror backup created before history rewrite
- 12-09 08:50 — Full commit history rewritten with `git filter-repo` using a local replacement list
- 12-09 09:05 — Clean history pushed to a recreated GitHub repository
- 12-09 ~09:12 — Re-cloned and verified clean across all commits; updated commit hashes in `ISSUES.md` (`bd0a86e`)

## Root cause
This occurred due to a missed planning step during documentation: public vs. private data boundaries were not defined before committing, and the privacy review happened after pushing instead of before.

## Resolution
Used `git filter-repo` (a Git history-rewriting tool) with a local text-replacement map to scrub all sensitive strings across all 16 commits while preserving the commit timeline. Pushed the rewritten history to a recreated repository so GitHub would not retain cached references to pre-rewrite commit hashes, then verified a fresh clone contained zero matches.

## Prevention
- Detailed inventory lives only in `private/` (git-ignored)
- Review `git status` and `git diff --staged` before every push
- Add a pre-commit hook to block MAC addresses and denylisted terms (tracked in `ISSUES.md`)
