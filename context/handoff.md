# Handoff

Notes for whoever picks this up next. Write anything you like outside the block below; Orchestrate
only ever rewrites the block between its markers.

<!-- orchestrate:session-state:start -->
<!-- Written by Orchestrate at the end of each session. Edits inside this block are
     replaced next session; anything OUTSIDE it is yours and is never touched. -->
### Engagement state — 2026-12-07
**Status:** on track — Cancel fix (Opportunity Canceled, Application Canceled, no Closed step) deployed and flow read back as v3; hand-testing and PR #1 merge sti…

**Done this session**
- Removed the 'Closed' step from the approval flow after finding no 'Closed' value exists on application Status
- Check-only validation passed (20 of 20 tests) and deployed to uozarks--revecast
- Read back the flow: version 3 is active with no 'Closed' step
- Committed and pushed to feature/admission-decision-request (670a508), updating PR #1
- Recorded ADR-022, replacing the cancellation part of ADR-021

**Open items**
- Hand-test cancellation: Opportunity Canceled with Cancel Date filled, application Canceled, email received
- Hand-test the 12 cases in docs/admission-decision-request.md
- Verify Individual Application button bar and Decision Requests related list on both layouts
- Merge PR #1 to main so main matches the sandbox
- Decide whether Reject should set exam Verification Date or only approval should
- Decide whether auto-granted access on admin and integration profiles should be removed
- Confirm Counselor checkbox interpretation with user (worth 1 point)
- Redo permissions backup if needed (9272 of 9274 rows captured)

**Decisions**
- Decision Request is master-detail child of Admissions Individual Application
- Exam stores verification status: Not Verified on Counselor submit, Accepted on Director approve, Rejected on Reject, unchanged on Return
- Exactly one Test Optional exam per Opportunity, enforced by unique hidden Opportunity Id field
- Exam only links to Contact and Account, not the Individual Application
- Only Admit, Hold and Deny create an Application Decision record
- Waive Deposit and Withdraw/Cancel only update Opportunity on approval
- Need more info maps to Hold
- Cancellation: Opportunity goes to Canceled with Cancel Date filled; application goes to Canceled via existing Opportunity flow (ADR-022, replaces ADR-021 cancel part)

**Blockers**
- Permissions backup incomplete (9272 of 9274 rows); rollback of the four profiles may not be exact

**Next**
- Hand-test cancellation on a Decision Request (existing sandbox record may be usable)
- Hand-test the remaining cases in docs/admission-decision-request.md
- Merge PR #1 to main
- Resolve Reject Verification Date question
- Decide on removing auto-granted profile access
- Verify button bar and related list on both layouts

**Checked live on 2026-12-07:** the repository
### Last session — 2026-12-07
| | |
|---|---|
| Type | BUILD |
| Outcome | COMPLETED |
| Branch | `main` |
| Session | `030bb5b3-df0c-4d71-a5d0-6e11eabe5c36` |
**In its own words (excerpt):**
━━ Build status (auto-checked from tool results — deploy = sf CLI exit, not runtime effect) ━━
• Code committed: yes (branch feature/admission-decision-request)
• Pushed to GitHub: yes
• Validated (sf deploy validate): yes
• Deployed to org: yes — uozarks--revecast · NOT read back from the org: the deploy's result listed no components (run it with --json, and not --async, so Orchestrate can check the org)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Fixed and live in the sandbox. When the Director approves a cancellation now:
- **Opportunity:** stage goes to **Canceled**, which Salesforce counts as a closed stage, and Cancel Date is filled with the approval date.
- **Individual Application:** status goes to **Canceled**. Your existing Opportunity flow does this, as it did before this build.
- **No new statuses:** none were added on Opportunity, Individual Application or Decision Request.

**What I found and changed**
- The previous run's deploy had gone through. Its version of the approval flow set the applications to "Closed". It never added a "Closed" status value to the application, and no application has that status now.
- I removed the "Closed" step from the approval flow,

_[summary truncated — see the session record for the full text]_
<!-- orchestrate:session-state:end -->
