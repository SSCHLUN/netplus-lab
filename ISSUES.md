# Open issues

Priority: **P1** = security or privacy, fix before the next push · **P2** = wrong or missing data · **P3** = polish

| Priority | Issue | Deliverable | Reason |
|---|---|---|---|
| P2 | No automated pre-commit check for MACs or denylisted terms | Pre-commit hook reading `private/` denylist + MAC regex | Prevent accidental recon/privacy leaks before commit |
| P2 | Device inventory IPs are stale (`.68.x` from Deco router mode) | Re-run `./scripts/discover.sh` and update `01-baseline/notes.md` to `192.168.1.0/24` | Network shifted to single NAT (AT&T routing, Deco in AP mode) |

## Done
| Date | Issue | Commit |
|---|---|---|
| 2026-12-09 | Detailed inventory still in commit history (rewritten via `git filter-repo` & verified clean) | `bd0a86e` |
| 2026-12-07 | Inventory exposed names and security models | `f1a69b0` |
| 2026-12-07 | Invalid prefix `/244` on AT&T subnet | `f1a69b0` |
| 2026-12-07 | Inventory incomplete (3 devices) | `d56278d` |
| 2026-12-07 | ATT Adressing complete | `03467d4` |
| 2026-12-08 | Addressed removing att broadcasting | `1ab6783` |
| 2026-12-08 | Updated discover.sh for user file permissions | `0046293` |
| 2026-12-08 | Updated README with AI disclosure | `dfe26b5` |

