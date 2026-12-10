# this project — project memory

Orchestrate keeps this file and the files under `context/` as the project's memory. Every session in
the project reads this file, `context/handoff.md` and `context/gotchas.md` before it starts.

## What this project is







We are rebuilding the admission decision process for the University of the Ozarks as an internal Salesforce screen flow, replacing the FormAssembly admission form. An Admission Counselor submits a decision request from the Opportunity, with a rubric for Test Optional applicants. The Executive Director of Admission reviews it and approves, rejects or returns it, and only approved decisions are applied to the applicant's records. Backup approval runs through a Secondary Approval group, so no one can approve their own request. The work matters because decisions currently run through an outside form, and bringing them into Salesforce keeps the record, the review and the notifications in one place.

_Kept up to date by Orchestrate from the sessions (last 2026-12-10). Edit it and Orchestrate leaves it to you._
<!-- orchestrate:summary beeb2aeda4e9 -->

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
- Decisions in [`context/decisions/`](context/decisions/) (144, newest first):
  - [ADR-141 — Reset the admission decision branch to the zip replay only](context/decisions/2026-12-10-reset-the-admission-decision-branch-to-the-zip-replay-only.md)
  - [Reset the admission decision branch to the zip replay only](context/decisions/2026-12-10-reset-admission-decision-branch-to-zip-replay.md)
  - [ADR-139 — Request flow admits only the Admission profiles and System Administrator, and the Admission profiles lose direct create](context/decisions/2026-12-10-request-flow-admits-only-the-admission-profiles-and-system-a.md)
  - [ADR-143 — ORCA is the main home for the admission decision build; open its pull request there](context/decisions/2026-12-10-orca-is-the-main-home-for-the-admission-decision-build.md)
  - [ADR-144 — ORCA is the main home for the admission decision build, not Glendon's repository](context/decisions/2026-12-10-orca-is-the-main-home-for-the-admission-decision-build-not-g.md)
  - [ADR-134 — Open a pull request into main for the admission decision branch, without merging](context/decisions/2026-12-10-open-a-pull-request-into-main-for-the-admission-decision-bra.md)
  - [ADR-086 — Look up the Admissions record type by name in the Request Admission Decision flow](context/decisions/2026-12-10-look-up-the-admissions-record-type-by-name-in-the-request-ad.md)
  - [ADR-137 — Lock submitted decision requests against any edit, including by admins](context/decisions/2026-12-10-lock-submitted-decision-requests-against-any-edit-including.md)
  - [ADR-087 — Keep the admission decision work on a feature branch until it is ready to publish](context/decisions/2026-12-10-keep-the-admission-decision-work-on-a-feature-branch-until-i.md)
  - [ADR-142 — Do not open a pull request for this build yet; hold it in the session copy (superseded)](context/decisions/2026-12-10-do-not-open-a-pull-request-for-this-build-yet-hold-it-in-the.md)
  - [ADR-136 — Correct the exam field description so it names the current flows](context/decisions/2026-12-10-correct-the-exam-field-description-so-it-names-the-current-f.md)
  - [ADR-133 — Bring the admission decision branch in by replaying its commits onto main](context/decisions/2026-12-10-bring-the-admission-decision-branch-in-by-replaying-its-comm.md)
  - [ADR-138 — Apply stops unless the approver is the Director, or a Secondary approver who is not the requester](context/decisions/2026-12-10-apply-stops-unless-the-approver-is-the-director-or-a-seconda.md)
  - [Add the sandbox-only admission decision parts to the feature branch](context/decisions/2026-12-10-add-sandbox-only-parts-to-admission-decision-branch.md)
  - [Deploy v4.3 to the sandbox, script-test on 4 applicants, report in Admission Reports](context/decisions/2026-12-09-v43-deploy-script-test-report-folder.md)
  - [ADR-059 — v4.3: Admission Admin gets Counselor access; office-email failures go to Joey Hughes](context/decisions/2026-12-09-v43-admission-admin-counselor-access-failure-email-to-joey.md)
  - [ADR-057 — v4.2: Counselor access on Admission Staff and Admission Exec; Decision button excludes Denied (superseded)](context/decisions/2026-12-09-v42-counselor-profiles-and-denied-excluded.md)
  - [ADR-054 — v4.1 keeps rubric on Person Examination, one Test Optional exam per Opportunity; access on profiles](context/decisions/2026-12-09-v41-rubric-on-person-examination-one-per-opportunity.md)
  - [ADR-056 — v4.1 open questions answered: button stage window, Reject date, Deny authority, email failure](context/decisions/2026-12-09-v41-open-questions-answered.md)
  - [ADR-053 — Decision Request is a master-detail child of Opportunity (v4.1)](context/decisions/2026-12-09-v41-decision-request-master-detail-to-opportunity.md)
  - [ADR-077 — uOzarks System Administrator can edit the Secondary Decision Approver field (superseded)](context/decisions/2026-12-09-uozarks-sysadmin-edits-backup-approver-field.md)
  - [ADR-080 — Secondary approvers can act on any Counselor's request except their own](context/decisions/2026-12-09-secondary-approvers-can-act-on-any-counselor-s-request-excep.md)
  - [ADR-079 — Admission Secondary Approval group replaces the Secondary Decision Approver user field](context/decisions/2026-12-09-secondary-approval-group-replaces-user-field.md)
  - [ADR-071 — Run the live email test on Aleah Hicks with Morgan Douglas as Counselor](context/decisions/2026-12-09-run-the-live-email-test-on-aleah-hicks-with-morgan-douglas-a.md)
  - [ADR-070 — Rubric score choices show the rubric sheet's wording](context/decisions/2026-12-09-rubric-score-wording-in-dropdown.md)
  - [ADR-069 — Rubric scores are 1–4 dropdowns; "Interviewed with" lists Admission Staff, Admission Admin and the Director](context/decisions/2026-12-09-rubric-dropdowns-interviewer-staff-admin-director.md)
  - [ADR-074 — Rebecca Willems is a backup approver for Tom Justice's and Morgan Douglas's requests](context/decisions/2026-12-09-rebecca-backup-approver-for-tom-and-morgan.md)
  - [ADR-067 — Decision form drops document-received dates; Admission Decision button goes first (superseded)](context/decisions/2026-12-09-no-document-dates-button-first.md)
  - [ADR-082 — New-request notices go to the Director group only](context/decisions/2026-12-09-new-request-notices-go-to-the-director-group-only.md)
  - [ADR-068 — Interview date is asked only on the Test Optional rubric screen](context/decisions/2026-12-09-interview-date-on-rubric-screen-only.md)
  - [ADR-075 — Finish the field and profile changes before the backup-approver build](context/decisions/2026-12-09-finish-the-field-and-profile-changes-before-the-backup-appro.md)
  - [ADR-072 — Email test run by script on Izabella Addison and Aleah Hicks](context/decisions/2026-12-09-email-test-run-by-script-on-izabella-addison-and-aleah-hicks.md)
  - [ADR-066 — Deploy the validated admission decision build to the revecast sandbox now](context/decisions/2026-12-09-deploy-the-validated-admission-decision-build-to-the-revecas.md)
  - [ADR-078 — Deploy the backup-approver ID fix to the revecast sandbox as flow v7](context/decisions/2026-12-09-deploy-the-backup-approver-id-fix-to-the-revecast-sandbox-as.md)
  - [ADR-073 — Delete the six document date fields from Decision Request records](context/decisions/2026-12-09-delete-the-six-document-date-fields-from-decision-request-re.md)
  - [ADR-083 — Delete the Secondary Decision Approver user field and its old flow versions](context/decisions/2026-12-09-delete-the-secondary-decision-approver-user-field-and-its-ol.md)
  - [ADR-085 — Create the Open Decision Requests report in the Admission Reports folder](context/decisions/2026-12-09-create-the-open-decision-requests-report-in-the-admission-re.md)
  - [ADR-084 — Count Pending and Returned Decision Requests as open](context/decisions/2026-12-09-count-pending-and-returned-decision-requests-as-open.md)
  - [ADR-065 — Decision button only at Application Complete and Hold; renamed "Admission Decision"](context/decisions/2026-12-09-button-application-complete-hold-renamed-admission-decision.md)
  - [ADR-062 — Build design v4.3 in session d581e4d6, sandbox only](context/decisions/2026-12-09-build-v43-in-this-session-sandbox-only.md)
  - [ADR-064 — Approve running the one-off email capacity check in the revecast sandbox](context/decisions/2026-12-09-approve-running-the-one-off-email-capacity-check-in-the-reve.md)
  - [ADR-081 — Amy Zamaripas leaves the Director group; Joey Hughes is the only Director](context/decisions/2026-12-09-amy-zamaripas-leaves-the-director-group-joey-hughes-is-the-o.md)
  - [ADR-076 — Amy Zamaripas joins the Admission Director group as a full approver (superseded)](context/decisions/2026-12-09-amy-zamaripas-joins-the-admission-director-group-as-a-full-a.md)
  - [ADR-052 — Write a standalone handoff prompt for the Build session, built from design v4](context/decisions/2026-12-08-write-a-standalone-handoff-prompt-for-the-build-session-buil.md)
  - [Waive deposit updates the Opportunity only (v4)](context/decisions/2026-12-08-v4-waive-deposit-opportunity-update-only.md)
  - [Applied Without Review report audience confirmed (v4)](context/decisions/2026-12-08-v4-report-audience-confirmed.md)
  - [Remove Waive Deposit and Cancel from the v4 design](context/decisions/2026-12-08-v4-remove-waive-deposit-and-cancel.md)
  - [v4 open questions answered (flow names, report audience, Lightning button, sender)](context/decisions/2026-12-08-v4-open-questions-answered.md)
  - [Drop the "Ozarks Admission" org-wide sender; email goes to admission@ozarks.edu (v4)](context/decisions/2026-12-08-v4-office-email-no-org-wide-sender.md)
  - ["Need more info" maps to Hold, labeled Hold (v4)](context/decisions/2026-12-08-v4-need-more-info-maps-to-hold.md)
  - [Flow naming convention for the Decision process (v4)](context/decisions/2026-12-08-v4-flow-naming-convention.md)
  - [ADR-008 — Email admission@ozarks.edu the outcome after approval (v4)](context/decisions/2026-12-08-v4-email-admission-office-on-approval.md)
  - [Director's own admission decisions need no approval (v4)](context/decisions/2026-12-08-v4-director-decisions-need-no-approval.md)
  - [v4 design is independent of the old build; its fate is decided elsewhere](context/decisions/2026-12-08-v4-design-independent-of-the-old-build.md)
  - [Counselor comment point is a Counselor choice (v4)](context/decisions/2026-12-08-v4-counselor-point-is-a-counselor-choice.md)
  - [Admission Office email scope (v4)](context/decisions/2026-12-08-v4-admission-office-email-scope.md)
  - [ADR-058 — Update the design and Build handoff to v4.2 and v3 with these answers](context/decisions/2026-12-08-update-the-design-and-build-handoff-to-v4-2-and-v3-with-thes.md)
  - [ADR-031 — Undo: record page restoration and extra test-data cleanup](context/decisions/2026-12-08-undo-record-page-and-test-data-choices.md)
  - [Step 5b keeps the Admission_Director group and PersonExamination.Opportunity__c](context/decisions/2026-12-08-step-5b-keep-director-group-and-exam-opportunity-field.md)
  - [Step 5a deletes the 4 build quick actions together with the 4 flows](context/decisions/2026-12-08-step-5a-delete-quick-actions-with-flows.md)
  - [Step 3 keeps read access to PersonExamination.Opportunity__c; Step 7 closes PR #1 and deletes the branch](context/decisions/2026-12-08-step-3-keep-exam-opportunity-read-and-step-7-close-pr.md)
  - [ADR-050 — Run the flow-conflict check now; two checks wait for an admin](context/decisions/2026-12-08-run-the-flow-conflict-check-now-two-checks-wait-for-an-admin.md)
  - [ADR-061 — If the admission office email fails, Joey Hughes is emailed at a stored address](context/decisions/2026-12-08-if-the-admission-office-email-fails-joey-hughes-is-emailed-a.md)
  - [ADR-041 — Document only the Cancel process, as its own record](context/decisions/2026-12-08-document-only-the-cancel-process-as-its-own-record.md)
  - [ADR-055 — Build the corrected design v4.1 and a new Build handoff prompt](context/decisions/2026-12-08-build-the-corrected-design-v4-1-and-a-new-build-handoff-prom.md)
  - [ADR-060 — Admission Admin users can submit decision requests (Counselor access), not approve them](context/decisions/2026-12-08-admission-admin-users-can-submit-decision-requests-counselor.md)
  - [ADR-026 — Undo the sandbox build with an asked-first, step-by-step undo prompt (superseded)](context/decisions/2026-12-07-undo-the-sandbox-build-with-an-asked-first-step-by-step-undo.md)
  - [ADR-027 — Undo the sandbox build in stages, with separate confirmations, after counting what exists](context/decisions/2026-12-07-undo-the-sandbox-build-in-stages-with-separate-confirmations.md)
  - [ADR-028 — Test data handling for the undo: delete the records and reset the Opportunities](context/decisions/2026-12-07-test-data-handling-for-the-undo-delete-the-records-and-reset.md)
  - [ADR-025 — Return the session to Joey Hughes](context/decisions/2026-12-07-return-the-session-to-joey-hughes.md)
  - [ADR-038 — Restore the three applications to their pre-build status and delete the follow-up tasks](context/decisions/2026-12-07-restore-the-three-applications-to-their-pre-build-status-and.md)
  - [ADR-037 — Restore the Opportunity pages to the layout's buttons; keep the Application Review page's own list](context/decisions/2026-12-07-restore-the-opportunity-pages-to-the-layout-s-buttons-keep-t.md)
  - [ADR-023 — Rename decision options to Cancel, Waive deposit and Hold for counselors](context/decisions/2026-12-07-rename-decision-options-to-cancel-waive-deposit-and-hold-for.md)
  - [ADR-029 — Pull request #1 handling: close it and delete the branch](context/decisions/2026-12-07-pull-request-1-handling-close-and-keep-the-branch-or-close-a.md)
  - [ADR-036 — Delete the build's test records and reset the 4 Opportunities](context/decisions/2026-12-07-delete-the-build-s-test-records-and-reset-the-4-opportunitie.md)
  - [ADR-024 — Cancel the admission decision build and remove it from the sandbox (superseded)](context/decisions/2026-12-07-cancel-the-admission-decision-build-and-remove-it-from-the-s.md)
  - [ADR-022 — Cancellation: Opportunity Canceled (closed), application Canceled; no new statuses](context/decisions/2026-12-07-cancel-sets-opportunity-canceled-and-application-canceled.md)
  - [ADR-021 — Cancellation closes the application; every outcome emails admission@ozarks.edu; buttons only from Application Complete to Registered](context/decisions/2026-12-07-cancel-email-and-button-stage-rules.md)
  - [ADR-030 — Build the reboot prompt from design v3 only](context/decisions/2026-12-07-build-the-reboot-prompt-from-design-v3-only.md)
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
  - [ADR-020 — Send an email alert on flow failure, then exit so the Opportunity still saves](context/decisions/2026-12-02-send-an-email-alert-on-flow-failure-then-exit-so-the-opportu.md)
  - [ADR-045 — Rename the Cumulative GPA flow API name to Opportunity_Create_Cumulative_GPA_Person_Education (repo only)](context/decisions/2026-12-02-rename-cumulative-gpa-flow-api-name.md)
  - [ADR-043 — Post the corrected PR #10 description as a comment, or have the person paste it](context/decisions/2026-12-02-post-the-corrected-pr-10-description-as-a-comment-or-have-th.md)
  - [ADR-022 — Opportunity-level duplicate guard, alert to admission@ozarks.edu](context/decisions/2026-12-02-opportunity-level-duplicate-guard-and-alert-recipient.md)
  - [ADR-040 — Keep the email alert level unchanged while deploying the flow](context/decisions/2026-12-02-keep-the-email-alert-level-unchanged-while-deploying-the-flo.md)
  - [ADR-019 — Email alert on flow failure, and a Contact-level duplicate guard](context/decisions/2026-12-02-email-alert-on-failure-and-contact-level-duplicate-guard.md)
  - [ADR-023 — Duplicate guard for Cumulative GPA records is Opportunity-level, not Contact-level](context/decisions/2026-12-02-duplicate-guard-for-cumulative-gpa-records-is-opportunity-le.md)
  - [ADR-044 — Decline the production deploy of the Cumulative GPA flow for now](context/decisions/2026-12-02-decline-the-production-deploy-of-the-cumulative-gpa-flow-for.md)
  - [ADR-041 — Cumulative GPA flow checks on every save; sandbox test run approved](context/decisions/2026-12-02-cumulative-gpa-flow-checks-on-every-save-and-sandbox-test-run.md)
  - [ADR-042 — Approve bulk deletion of ZZ GPA Test records in the uozarks--revecast sandbox](context/decisions/2026-12-02-approve-bulk-deletion-of-zz-gpa-test-records-in-the-uozarks.md)
  - [ADR-021 — Add a Contact-level duplicate guard for Cumulative GPA records (superseded)](context/decisions/2026-12-02-add-a-contact-level-duplicate-guard-for-cumulative-gpa-recor.md)
  - [ADR-007 — Use Identifier for the term and keep Degree name as Cumulative GPA (superseded)](context/decisions/2026-11-19-use-identifier-for-the-term-and-keep-degree-name-as-cumulati.md)
  - [ADR-017 — Trigger the Cumulative GPA flow on Opportunity when Applicant Date is first filled in](context/decisions/2026-11-19-trigger-the-cumulative-gpa-flow-on-opportunity-when-applican.md)
  - …and 32 earlier decisions in `context/decisions/`
<!-- /orchestrate:auto-index -->

