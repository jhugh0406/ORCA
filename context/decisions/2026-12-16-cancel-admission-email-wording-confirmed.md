# ADR-019 — Cancel Admission email wording confirmed; rubric score line dropped

**Date:** 2026-12-16 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Builds on:** ADR-018

## Decision
- The Cancel email to Ozarks Admission uses the drafted wording in D01: subject "Admission cancellation approved: <Applicant>", opening "An admission cancellation has been approved and applied.", same layout, outcome shown as Cancel.
- The rubric score line is dropped for Cancel (owner confirmed).
- Delivery is by a Cancel branch in the existing `[Decision Request]: Notify Admission Office` flow, not a separate flow.
- Next step: hand the design to a Build session.

## Still open (carried to Build)
- Whether Cancel is reinstated in v4 (current decision: not reinstated).
- Current Requested Outcome picklist values (not read).
- What opens the existing Review Decision Request flow (not checked).
- Admin to confirm profiles for admission@ozarks.edu.
- Assign Admissions Counselor 2027 flow and subflows (not checked).
- Values of the Admission_Office_Email and Admission_Decision_Failure_Recipient labels (not checked).
