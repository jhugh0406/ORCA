# ADR-028 — Cancel secondary approvers, first notice and reminder timing

**Date:** 2026-12-18 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Refines:** ADR-026 (secondary approvers), ADR-027 (stuck-request notification)

## Decision

- Secondary approvers for Cancel are the existing public group **Admission Secondary Approval** (Admission_Secondary_Approval). Rule matches the admission-decision Review flow: a secondary approver may review any Cancel request except one they raised themselves. Only Directors skip approval on their own requests.
- The **first** bell and email for a new Cancel request go to **Directors only** (Notify Director unchanged in recipients).
- A daily scheduled reminder goes to Directors **and** Secondary Approvers for any Cancel request still Pending Director Review that is **more than 1 day old**, repeating daily until reviewed. This includes a Director's abandoned own request (Applied Without Review).

## Why

Joseph Hughes chose these when asked on 2026-12-18 (session 7d44f32b).
