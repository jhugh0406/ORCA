# this project — project memory

Orchestrate keeps this file and the files under `context/` as the project's memory. Every session in
the project reads this file, `context/handoff.md` and `context/gotchas.md` before it starts.

## What this project is


The Opportunity Cancel flow lets staff request cancellation of an applicant's Opportunity from Application Complete onward, with Director approval, reinstatement to the prior stage, and notifications to counselors and Ozarks Admission. It exists to give admissions a controlled, auditable way to remove applications that should no longer progress.

_Kept up to date by Orchestrate from the sessions (last 2026-12-08). Edit it and Orchestrate leaves it to you._
<!-- orchestrate:summary e5db76b8aa97 -->

## Where things are

- `context/handoff.md` — where things stand, updated at the end of every session
- `context/gotchas.md` — what will bite you; add to it, never remove

<!-- created by Orchestrate 2026-12-08 -->

<!-- orchestrate:auto-index -->
**Index** (kept by Orchestrate from what this memory holds; edit outside these markers):
- [`context/handoff.md`](context/handoff.md) — where things stand and what is next — start here
- [`context/goals.md`](context/goals.md) — goals, success criteria and scope
- [`context/environment.md`](context/environment.md) — orgs, sandboxes and connection references
- [`context/gotchas.md`](context/gotchas.md) — what will bite you
- [`context/sessions/README.md`](context/sessions/README.md) — one record per session: what each did, decided and left open
- Decisions in [`context/decisions/`](context/decisions/) (28, newest first):
  - [ADR-026 — Director-group check and secondary approvers are required before Cancel approval](context/decisions/2026-12-18-director-group-check-and-secondary-approvers-are-required-be.md)
  - [ADR-028 — Cancel secondary approvers, first notice and reminder timing](context/decisions/2026-12-18-cancel-secondary-approvers-and-reminder.md)
  - [ADR-027 — Build a notification for Cancel requests stuck in Pending Director Review](context/decisions/2026-12-18-build-a-notification-for-cancel-requests-stuck-in-pending-di.md)
  - [ADR-025 — Review button on a Cancel request opens the Cancel review screens directly](context/decisions/2026-12-16-review-button-on-a-cancel-request-opens-the-cancel-review-sc.md)
  - [ADR-017 — Director approval step for Cancel sends a bell and an email](context/decisions/2026-12-16-director-approval-step-for-cancel-sends-a-bell-and-an-email.md)
  - [ADR-023 — Deploy the Cancel build to the uozarks--revecast sandbox](context/decisions/2026-12-16-deploy-the-cancel-build-to-the-uozarks-revecast-sandbox.md)
  - [ADR-015 — Cancel has no reinstate; Review flow gets a Cancel guard (superseded)](context/decisions/2026-12-16-cancel-has-no-reinstate-review-flow-gets-a-cancel-guard.md)
  - [ADR-014 — Cancel has no reinstate; Review flow gets a Cancel guard (superseded)](context/decisions/2026-12-16-cancel-has-no-reinstate-and-needs-a-review-flow-guard.md)
  - [ADR-016 — Cancel Director approval step sends a bell and an email (superseded)](context/decisions/2026-12-16-cancel-director-approval-step-also-sends-an-email.md)
  - [ADR-018 — Cancel decision emails reuse the existing Decision Request email flow with a Cancel branch](context/decisions/2026-12-16-cancel-decision-emails-reuse-the-existing-decision-request-e.md)
  - [ADR-021 — Cancel button shows from Applicant onward, not Application Submitted](context/decisions/2026-12-16-cancel-button-shows-from-applicant-onward-not-application-su.md)
  - [ADR-020 — Cancel button shows from Applicant onward; Apply Decision Request gets a Cancel guard](context/decisions/2026-12-16-cancel-button-from-applicant-onward-and-apply-guard.md)
  - [ADR-022 — Cancel build committed to feature/cancel-request, not main](context/decisions/2026-12-16-cancel-build-committed-to-feature-cancel-request-not-main.md)
  - [ADR-019 — Cancel Admission email wording confirmed; rubric score line dropped](context/decisions/2026-12-16-cancel-admission-email-wording-confirmed.md)
  - [ADR-024 — Approved one-time rolled-back functional test of the Cancel change in the sandbox](context/decisions/2026-12-16-approved-one-time-rolled-back-functional-test-of-the-cancel.md)
  - [ADR-011 — Cancel requests will not add a value to the Requested Outcome picklist yet](context/decisions/2026-12-15-cancel-requests-will-not-add-a-value-to-the-requested-outcom.md)
  - [ADR-009 — Cancel requests are stored on the Decision Request object](context/decisions/2026-12-15-cancel-requests-use-decision-request-object.md)
  - [ADR-010 — Cancel requests are stored on the Decision Request object](context/decisions/2026-12-15-cancel-requests-are-stored-on-the-decision-request-object.md)
  - [ADR-012 — Cancel is its own flow and button, with Decision Request as its hub](context/decisions/2026-12-15-cancel-is-a-separate-flow-and-button-using-decision-request.md)
  - [ADR-013 — Cancel has its own Director approval step](context/decisions/2026-12-15-cancel-has-its-own-director-approval-step.md)
  - [ADR-005 — Flow naming standard](context/decisions/2026-12-08-flow-naming-standard.md)
  - [ADR-006 — Flow labels follow a fixed three-pattern naming standard](context/decisions/2026-12-08-flow-labels-follow-a-fixed-three-pattern-naming-standard.md)
  - [ADR-007 — Existing flow label "Opportunity Update Individual Application Fields" is not renamed](context/decisions/2026-12-08-existing-opportunity-flow-label-not-renamed.md)
  - [ADR-008 — Cancel requests are not stored on Application Decision (superseded)](context/decisions/2026-12-08-cancel-requests-are-not-stored-on-application-decision.md)
  - [ADR-004 — Cancel flow: reinstate stage, counselor on Reject, Director self-requests](context/decisions/2026-12-08-cancel-open-points-resolved.md)
  - [ADR-002 — Cancel notifications go to the Director group and the Ozarks Admission address](context/decisions/2026-12-08-cancel-notifications-go-to-the-director-group-and-the-ozarks.md)
  - [ADR-001 — Cancel is a Lightning quick action on the Opportunity, shown only on six stages](context/decisions/2026-12-08-cancel-is-a-lightning-quick-action-on-the-opportunity-shown.md)
  - [ADR-003 — Cancel flow: scope, rules and notifications confirmed (superseded)](context/decisions/2026-12-08-cancel-flow-scope-and-rules-confirmed.md)
<!-- /orchestrate:auto-index -->

