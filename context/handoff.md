# Handoff

Notes for whoever picks this up next. Write anything you like outside the block below; Orchestrate
only ever rewrites the block between its markers.

<!-- orchestrate:session-state:start -->
<!-- Written by Orchestrate at the end of each session. Edits inside this block are
     replaced next session; anything OUTSIDE it is yours and is never touched. -->
### Engagement state — 2026-12-07
**Status:** on track — Cancel fix live as flow v3; cancel labels renamed (Cancel, Waive deposit, Hold) and deployed; hand-testing and PR #1 merge still pending

**Done this session**
- Renamed counselor request labels to Cancel, Waive deposit and Hold, and the Requested Action picklist labels to Hold and Cancel
- Validated and deployed to uozarks--revecast (2 components, all 38 org tests passed); labels read back from org
- Pushed commit 700a388 to feature/admission-decision-request, updating PR #1
- Stored picklist values unchanged, so approval logic and the 4 existing Decision Requests are unaffected

**Open items**
- Hand-test cancellation: Opportunity Canceled with Cancel Date filled, application Canceled, email received
- Hand-test the remaining cases in docs/admission-decision-request.md
- Bell notifications and admission@ozarks.edu emails still show stored values ('Withdraw or Cancel'), not the new labels; user to decide whether to change them
- Verify Individual Application button bar and Decision Requests related list on both layouts
- Merge PR #1 to main so main matches the sandbox
- Decide whether Reject should set exam Verification Date or only approval should
- Decide whether auto-granted access on admin and integration profiles should be removed
- Confirm Counselor checkbox interpretation with user (worth 1 point)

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
- Decide whether to update bell and email messages to the new labels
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

I've changed all four labels and deployed them to the uozarks--revecast sandbox. I read both changed parts back from the org afterwards and the new labels are there.

**What Counselors now see**

| Before | Now |
|---|---|
| Be cancelled | **Cancel** |
| Have their deposit waived | **Waive deposit** |
| Withdrawn (the "withdraw" option for applicants) | **Cancel** |
| Hold (need more information) | **Hold** |

- **Counselor request screen:** all the choices above are updated. The live version of the flow (version 3) shows only the new labels.
- **Requested Action field on Decision Request:** the labels now read **Hold** and **Cancel**, so records and list views match the screen.
- **What stays the same:** only the labels changed. Th

_[summary truncated — see the session record for the full text]_
<!-- orchestrate:session-state:end -->
