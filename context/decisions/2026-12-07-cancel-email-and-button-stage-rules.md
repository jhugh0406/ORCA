# ADR-021 — Cancellation closes the application; every outcome emails admission@ozarks.edu; buttons only from Application Complete to Registered

**Date:** 2026-12-07 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none (refines ADR-004)

## Decision

1. **Withdraw / Cancel approved:** Opportunity stage = Canceled, Cancel Date = approval date, and the Admissions Individual Application status = **Closed** (a new status value). This overrides the existing flow that sets the application to Canceled.
2. **Email:** every Director outcome (Approve, Return, Reject, and the Director's own requests applied without review) sends an email to admission@ozarks.edu from the 'Ozarks Admission' org-wide address, naming the applicant, the action, the Director's comments and a link to the Opportunity.
3. **Buttons:** the decision buttons show only when the Opportunity stage is Application Complete, Hold, Accepted, Denied, Deposited or Registered (hidden on earlier stages, Canceled and Enrolled). Enforced by visibility rules on the record pages, with the Counselor flow blocking other stages as a backstop.

## Why

Joseph Hughes chose these in the Build session on 2026-12-07.
