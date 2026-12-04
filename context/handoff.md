# Handoff

Notes for whoever picks this up next. Write anything you like outside the block below; Orchestrate
only ever rewrites the block between its markers.

<!-- orchestrate:session-state:start -->
<!-- Written by Orchestrate at the end of each session. Edits inside this block are
     replaced next session; anything OUTSIDE it is yours and is never touched. -->
### Engagement state — 2026-12-04
**Status:** on track — Admission Decision rebuilt as master-detail; validated on PR #1, not deployed. Review/merge and deploy remain.

**Done this session**
- Exam selection simplified: linked exam first, else create new at Counselor submit (step 2 removed)
- Director approval sets exam Verification Status to Accepted with Verification Date (flow description and test guide updated)
- Test guide docs/admission-decision-request.md updated (test case 4 expects new exam for unlinked older exam)
- Pushed feature/admission-decision-request and commented on PR #1
- Check-only validation passed: 44 components, all 18 org tests passed

**Open items**
- Review and merge PR #1 (description still describes v1; comment added)
- Deploy to org (not yet deployed)
- Add Joey Hughes to Director group via branch script
- Hand-test the 12 cases in docs/admission-decision-request.md (flows untested at runtime)
- Verify Individual Application button bar after deploy
- Confirm Counselor checkbox interpretation with user (worth 1 point)
- Revise design document to v4 (not confirmed done)
- Confirm Counselors seeing each other's requests is acceptable

**Decisions**
- Decision Request is master-detail child of Admissions Individual Application
- Exam stores verification status: Not Verified on Counselor submit, Accepted on Director approve, Rejected on Reject, unchanged on Return
- Exactly one Test Optional exam per Opportunity, enforced by unique hidden Opportunity Id field
- Exam only links to Contact and Account, not the Individual Application
- Only Admit, Hold and Deny create an Application Decision record
- Waive Deposit and Withdraw/Cancel only update Opportunity on approval
- Need more info maps to Hold
- Rubric: 'Counselor supports admission' checkbox worth 1 point; max Total Score 37

**Blockers**
- None

**Next**
- Review and merge PR #1 to main
- Run a Deploy session to ship to the org
- Add Joey Hughes to the Director group using the branch script
- Hand-test the 12 cases in docs/admission-decision-request.md
- Verify Individual Application button bar and related list after deploy

**Checked live on 2026-12-04:** the repository
### Last session — 2026-12-04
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
• Validated (sf deploy validate): NOT verified
• Deployed to org: no deploy in this session run — if an earlier run deployed, verify in the target org
Next: open/refresh the PR → review → merge to main → run a Deploy session to ship. This work is NOT live yet.
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

I've made both changes, and they passed validation against the sandbox. Nothing is deployed yet. The changes are pushed to `feature/admission-decision-request`, which updates [pull request #1](https://github.com/jhugh0406/ORCA/pull/1), and I added a comment there explaining the change.

**What changed**
- **Step 2 is gone.** The Counselor flow now picks the exam in two steps:
  1. It uses the Test Optional exam already linked to this Opportunity.
  2. If there isn't one, it creates a new exam when the Counselor submits.
- **Director approval:** the exam's Verification Status becomes **Accepted**, and Verification Date is set to the date and time of approval.
  - The flow already did this from the

_[summary truncated — see the session record for the full text]_
<!-- orchestrate:session-state:end -->
