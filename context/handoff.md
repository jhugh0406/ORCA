# Handoff

Notes for whoever picks this up next. Write anything you like outside the block below; Orchestrate
only ever rewrites the block between its markers.

<!-- orchestrate:session-state:start -->
<!-- Written by Orchestrate at the end of each session. Edits inside this block are
     replaced next session; anything OUTSIDE it is yours and is never touched. -->
### Engagement state — 2026-12-04
**Status:** on track — Admission Decision rebuilt as master-detail on Individual Application; validated on feature branch (PR #1), not deployed. Next: review/merg…

**Done this session**
- Reworked Decision Request as master-detail child of Admissions Individual Application (14 fields, related list on application layouts)
- Scores saved to Person Examination (Test Optional) with verification status; Application Decision Score copied from exam
- Added Opportunity lookup and unique hidden Opportunity Id to Person Examination (one exam per Opportunity)
- Exam selection logic: linked exam, else newest unlinked Test Optional exam, else create new
- Flows rollback on save failure; clearer message when no Admissions application exists
- Committed and pushed test guide docs/admission-decision-request.md (previously never committed)
- Validated 51 components; all 18 existing org tests passed; check-only, nothing deployed

**Open items**
- Review and merge PR #1 (description still describes v1; comment added)
- Deploy to org (not yet deployed)
- Add Joey Hughes to Director group via branch script (group membership is data)
- Hand-test the 12 cases in docs/admission-decision-request.md (flows untested at runtime)
- Verify Individual Application button bar after deploy
- Confirm Counselor checkbox interpretation with user (Counselor's checkbox worth 1 point)
- Revise design document to v4 (not confirmed done)
- Counselors can now see each other's requests (master-detail access follows application; Admissions role can edit all); confirm acceptable

**Decisions**
- Decision Request is master-detail child of Admissions Individual Application (replaces private record + Director sharing rule)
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
- Hand-test flows using docs/admission-decision-request.md (12 cases)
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
• Validated (sf deploy validate): yes
• Deployed to org: no deploy in this session run — if an earlier run deployed, verify in the target org
Next: open/refresh the PR → review → merge to main → run a Deploy session to ship. This work is NOT live yet.
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

I've reworked the build with all four of your answers. It passed validation against the sandbox, and nothing was deployed. The changes are pushed to `feature/admission-decision-request`, which updates [pull request #1](https://github.com/jhugh0406/ORCA/pull/1). I added a comment there, because the original description still describes the first version.

**Your four answers, all done**
- **Scores saved when the Counselor submits, then verified:**
  - The rubric is saved to the Test Optional exam as "Not Verified".
  - The Director edits the same exam record. Approve sets it to "Accepted" and Reject sets it to "Rejected". Return leaves it as it is for the Counselor.
  - The Application Decision's Score is c

_[summary truncated — see the session record for the full text]_
<!-- orchestrate:session-state:end -->
