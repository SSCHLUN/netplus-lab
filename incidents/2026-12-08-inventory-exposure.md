# Incident: device inventory exposed in public repo

**Date:** 2026-12-08 · **Severity:** Low · **Status:** Resolved

## Summary
For about 1 day on github my inventory list gave a logical map of all devices and their relative conenctions on my network. I resolved this by removing personal identification from each device and creating generic buckets for device types. I also rebuilt the repo so old commit history could not be referenced as that would still have the sensitive data present.

## Impact
I exposed private IP addresses, who in my family the device was connected to, and a systematic map of devices that could be compromised should any one person be compromised.

## Timeline
- 12-07 11:22 Detailed inventory pushed
- 12-07 ~11:25 Exposure identified during review
- 12-07 11:30 Current files made generic
- 12-08 xx:xx History rewritten with git filter-repo, force-pushed
- 12-08 xx:xx Verified clean from an outside clone

## Root cause
This occured due to a critical missed step in planning during documentation. I never considered prior to posting what data I wanted exposed and my review happened after a push not before. 

## Resolution
I chose to use githubs filter-repo so that I could replace over all of the text and importantly keep a copy of my commit history. The goal was to secure the network while also maintaining a full history of actions taken in this repo. 

## Prevention
- Detailed inventory lives only in private/
- [next item: an automatic check before each commit]