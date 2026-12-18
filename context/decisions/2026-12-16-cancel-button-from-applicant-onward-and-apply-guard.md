# ADR-020 — Cancel button shows from Applicant onward; Apply Decision Request gets a Cancel guard

**Date:** 2026-12-16 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** ADR-001 stage list (six stages)

## Decision
- The Cancel button and Cancel Request flow allow these Opportunity stages: Applicant, Application Complete, Hold, Accepted, Denied, Deposited, Registered. ("Application Submitted" in ADR-003 does not exist in uozarks--revecast; Applicant is the closest stage.)
- `[Autolaunched]: Apply Decision Request` also gets a Cancel guard at the start, so it never creates an Application Decision for a Cancel request (second safety net beside the Review flow guard).
- Build is committed on branch `feature/cancel-request` with a pull request to main.
