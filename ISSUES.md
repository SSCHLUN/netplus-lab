# Open issues

Priority: **P1** = security or privacy, fix before the next push · **P2** = wrong or missing data · **P3** = polish

| Priority | Issue | Deliverable | Reason |
|---|---|---|---|
| P2 | AT&T row has `X` for Gateway and DNS | Gateway `192.168.1.254`, DNS from admin page | Addressing table is the base for every later project |
| P2 | Session log lacks "Next" and "Stopped here" | Both filled at end of each session | Next session starts without reconstructing where I was |
| P2 | AT&T Wi-Fi shutoff has no reason logged | One line explaining why | Design decisions are what the write-up is for |
| P2 | `discover.sh` leaves root-owned scan files | `SUDO_USER` chown block at end of script | Running with sudo breaks saving in VS Code |
| P3 | README still scaffold text | Intro line + AI disclosure | First 10 seconds a recruiter spends on the repo |
| P3 | Detailed inventory still in commit history | Squash + force push (optional) | Removes old family/security device details |
| P3 | Parking lot empty | Add PR-workflow idea | Keeps new ideas parked instead of started |

## Done
| Date | Issue | Commit |
|---|---|---|
| 2026-12-07 | Inventory exposed names and security models | `52679bb` |
| 2026-12-07 | Invalid prefix `/244` on AT&T subnet | `52679bb` |
| 2026-12-07 | Inventory incomplete (3 devices) | `6e6655c` |