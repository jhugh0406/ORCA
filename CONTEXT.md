# this project — project memory

Orchestrate keeps this file and the files under `context/` as the project's memory. Every session in
the project reads this file, `context/handoff.md` and `context/gotchas.md` before it starts.

## What this project is


We are turning the admissions form at https://ozarks.tfaforms.net/168 into a full admission decision screen. An Admission Counselor submits a decision request, the Director is notified and approves or denies it through an internal screen flow, and on approval a workflow creates the Admission Decision record. The aim is to keep the Director's approval step in place so decisions are never applied before review, and to identify each applicant reliably by record Id rather than by name or email.

_Kept up to date by Orchestrate from the sessions (last 2026-12-04). Edit it and Orchestrate leaves it to you._
<!-- orchestrate:summary 3101667746ed -->

## Where things are

- `context/handoff.md` — where things stand, updated at the end of every session
- `context/gotchas.md` — what will bite you; add to it, never remove

<!-- created by Orchestrate 2026-12-04 -->

<!-- orchestrate:auto-index -->
**Index** (kept by Orchestrate from what this memory holds; edit outside these markers):
- [`context/handoff.md`](context/handoff.md) — where things stand and what is next — start here
- [`context/goals.md`](context/goals.md) — goals, success criteria and scope
- [`context/environment.md`](context/environment.md) — orgs, sandboxes and connection references
- [`context/gotchas.md`](context/gotchas.md) — what will bite you
- [`context/sessions/README.md`](context/sessions/README.md) — one record per session: what each did, decided and left open
- Decisions in [`context/decisions/`](context/decisions/) (23, newest first):
  - [ADR-023 — Rename decision options to Cancel, Waive deposit and Hold for counselors](context/decisions/2026-12-07-rename-decision-options-to-cancel-waive-deposit-and-hold-for.md)
  - [ADR-022 — Cancellation: Opportunity Canceled (closed), application Canceled; no new statuses](context/decisions/2026-12-07-cancel-sets-opportunity-canceled-and-application-canceled.md)
  - [ADR-021 — Cancellation closes the application; every outcome emails admission@ozarks.edu; buttons only from Application Complete to Registered](context/decisions/2026-12-07-cancel-email-and-button-stage-rules.md)
  - [ADR-004 — Waive deposit and withdraw/cancel outcomes update the Opportunity on approval](context/decisions/2026-12-04-waive-deposit-and-withdraw-cancel-outcomes-update-the-opport.md)
  - [ADR-010 — Use a custom Director screen flow for the approval step, not a standard Approval Process](context/decisions/2026-12-04-use-a-custom-director-screen-flow-for-the-approval-step-not.md)
  - [ADR-013 — Test Optional rubric scores live on Person Examination (Test Optional record type), not on Decision Request](context/decisions/2026-12-04-test-optional-scores-live-on-person-examination.md)
  - [ADR-015 — Test Optional scores are written to Person Examination at submit, then verified](context/decisions/2026-12-04-test-optional-scores-are-written-to-person-examination-at-su.md)
  - [ADR-014 — One Test Optional exam per Opportunity; Decision Request is a master-detail child of Individual Application](context/decisions/2026-12-04-test-optional-exam-per-opportunity-and-master-detail.md)
  - [ADR-006 — Test Optional applicants are scored on a 37-point rubric](context/decisions/2026-12-04-test-optional-applicants-are-scored-on-a-37-point-rubric.md)
  - [ADR-012 — Skip approval when the Director submits a request as Counselor](context/decisions/2026-12-04-skip-approval-when-the-director-submits-a-request-as-counsel.md)
  - [ADR-005 — Rejected or returned requests notify the Counselor](context/decisions/2026-12-04-rejected-or-returned-requests-notify-the-counselor.md)
  - [ADR-011 — Grant access to the admission decision objects directly on profiles, not through permission sets](context/decisions/2026-12-04-grant-access-to-the-admission-decision-objects-directly-on-p.md)
  - [ADR-017 — Exam picked by Opportunity only; Director approval sets Accepted plus Verification Date](context/decisions/2026-12-04-exam-selection-and-verification-on-approval.md)
  - [ADR-016 — Exam records are not linked to the Individual Application](context/decisions/2026-12-04-exam-records-are-not-linked-to-the-individual-application.md)
  - [Director and outcome rules for admission decisions](context/decisions/2026-12-04-director-and-outcome-rules-for-admission-decisions.md)
  - [ADR-019 — Deploy the admission decision build to the uozarks--revecast sandbox](context/decisions/2026-12-04-deploy-the-admission-decision-build-to-the-uozarks-revecast.md)
  - [ADR-007 — Decision button goes on all layouts and record types](context/decisions/2026-12-04-decision-button-goes-on-all-layouts-and-record-types.md)
  - [ADR-002 — Counselor requests go to a Pending Director Review step before any Application Decision is created](context/decisions/2026-12-04-counselor-requests-go-to-a-pending-director-review-step-befo.md)
  - [ADR-001 — Build the admission decision flow as an internal screen flow inside Salesforce, not FormAssembly](context/decisions/2026-12-04-build-the-admission-decision-flow-as-an-internal-screen-flow.md)
  - [ADR-018 — Approving sets Accepted status and fills Verification Date on the exam](context/decisions/2026-12-04-approving-sets-accepted-status-and-fills-verification-date-o.md)
  - [ADR-009 — Custom Director screen flow, profile-based access, Director's own requests apply without review](context/decisions/2026-12-04-adr-009-custom-director-flow-profile-access-director-self-requests.md)
  - [ADR-008 — Application Decision records only for Admit, Hold and Deny; remaining design rules](context/decisions/2026-12-04-adr-008-decision-records-only-for-admit-hold-deny-and-remaining-rules.md)
  - [ADR-020 — Add Joey Hughes to the Admission Director group after deploy](context/decisions/2026-12-04-add-joey-hughes-to-the-admission-director-group-after-deploy.md)
<!-- /orchestrate:auto-index -->

