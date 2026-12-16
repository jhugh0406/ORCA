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
