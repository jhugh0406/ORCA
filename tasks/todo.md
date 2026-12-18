# Cancel change build (Build session 7d44f32b)
Goal: build the Cancel process per ADR-001..019 (D01 itself not reachable; spec rebuilt from ADRs + live flows).

## Phase 1 — read (done)
- [x] Read Decision_Request__c, Requested_Outcome__c (Admit/Hold/Deny, restricted), Status__c
- [x] Read custom labels: Admission_Office_Email=admission@ozarks.edu, Admission_Decision_Failure_Recipient=jhughes@ozarks.edu
- [x] Read [Opportunity] Assign Admissions Counselor 2027 — runs only on open Opps (IsClosed=false); Canceled is closed, so no owner reassignment; no subflows
- [x] Read Apply / Review / Request / Notify Director / Notify Admission Office / Notify Counselor flows
- [x] Opportunity: Canceled stage exists (closed); Cancel_Date__c exists and is already stamped by [Opportunity] Update Opportunity Fields
- [x] Pages: org default = Ozarks_Opportunity_Record_Page_Three_Column; Decision action also on Admissions_Opportunity_Page
- [x] Access: Admission profiles have Run Flows, Decision_Request__c CRUD via profiles; no new fields -> no new grants needed

## Phase 2 — build
- [ ] Requested_Outcome__c: add Cancel
- [ ] New [Autolaunched]: Apply Cancel Request
- [ ] New [Screen Flow]: Cancel Request
- [ ] New [Screen Flow]: Cancel Director Review
- [ ] Review Decision Request: Cancel guard
- [ ] Apply Decision Request: Cancel guard (if approved)
- [ ] Notify Director: Cancel branch (bell + email -> Cancel review flow)
- [ ] Notify Admission Office: Cancel branch (ADR-019 wording, no rubric line)
- [ ] Quick action Opportunity.Cancel_Request + both pages with stage visibility
## Phase 3/4 — validate, deploy, verify (rollback test of apply step)
## Phase 5 — commit, push, PR

## Review (2026-12-16)
- [x] Deployed to uozarks--revecast (11/11 components)
- [x] Rolled-back functional test run (scripts/cancel_rollback_test.apex, approved by Joseph Hughes):
  - T1: Apply Decision Request refused a Cancel request; request stayed Pending; 0 Application Decisions created
  - T2: Apply Cancel Request set stage Canceled (closed), Cancel Date 2026-12-16, request Approved with Decision Date and comments; no Application Decision linked; 0 created
  - T3: re-running the apply step on the Approved request was refused, nothing changed
  - Transaction rolled back by the final forced error; no records saved, no email sent
- Not tested: the two screen flows' screens, the Director self-apply path, the notify emails and bell, and the button visibility on the pages (need a click-through in the sandbox)

## Review — Review button for Cancel requests (2026-12-16)
- [x] Review Decision Request: Cancel requests now run Cancel Director Review as a subflow (no stop screen / link)
- [x] Validated and deployed to uozarks--revecast (0Afh8000000earBCAQ); v10 Active, read back from the org
- [ ] Click-through test of the Review button on a Cancel request

## 2026-12-18 — Secondary approvers + stuck-request reminder (ADR-026/027/028)
- [x] Apply Cancel Request: approver must be a Director, or a secondary approver who is not the requester; group-missing and fault handling
- [x] Cancel Director Review: secondary approvers can review (not own requests); stop when a group is missing; fault paths on lookups
- [x] Cancel Request: fault paths on lookups; stop when Director group missing; wording mentions secondary approvers
- [x] New [Scheduled]: Cancel Request Pending Reminder — daily, Cancel requests Pending Director Review > 1 day, bell + email to Directors and Secondary Approvers
- [x] Apex test class CancelRequestFlowsTest (Director self-apply, secondary approve, secondary own refused, non-approver refused, reject path)
- [x] Quick action label "Cancel Opportunity"
- [x] Validate, deploy to uozarks--revecast, read back, commit + push feature/cancel-request
- Notify Director unchanged: first notice stays Directors only (answer 2026-12-18)

## Review — secondary approvers + reminder (2026-12-18)
- Validate 0Afh8000000fJJfCAM: 6/6 components, 7/7 CancelRequestFlowsTest methods passed; quick deploy 0Afh8000000fJptCAE Succeeded 6/6
- Read back: Apply Cancel Request v2, Cancel Director Review v2, Cancel Request v2 Active (v1 of each Obsolete = rollback point); Scheduled reminder v1 Active; CronTrigger WAITING, next 2026-12-19T13:00Z (7:00 AM Central); quick action label "Cancel Opportunity"; ApexClass Active
- Tests cover: Director self-apply; secondary approves counselor request; secondary approves Director's pending request; secondary refused on own request; counselor and blank approver refused; 20 requests rejected in bulk (Notify Counselor runs, nothing canceled, apply refuses Rejected); Apply Decision Request refuses Cancel
- Not tested: screens of the 2 screen flows (cannot run from Apex), the reminder flow (scheduled flows cannot be started from Apex; 0 pending Cancel requests today), bell/email delivery
- Changed from plan: "second secondary approver" test replaced by "secondary approves a Director's request" because only 2 Salesforce Platform licences are spare; group-missing stop fires when EITHER group is missing (review + apply), Director group only (request)
- Not done here: compare changed flows against production (needs a Diff session with both orgs)
