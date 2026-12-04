# Handoff

Notes for whoever picks this up next. Write anything you like outside the block below; Orchestrate
only ever rewrites the block between its markers.

<!-- orchestrate:session-state:start -->
<!-- Written by Orchestrate at the end of each session. Edits inside this block are
     replaced next session; anything OUTSIDE it is yours and is never touched. -->
### Engagement state — 2026-12-04
**Status:** on track — Admission Decision built and validated on feature branch (PR #1); not deployed. Next: merge, deploy, add Joey to Director group, hand-test.

**Done this session**
- Built Decision Request object (24 fields, tab, 3 list views, sharing rule for Director group)
- Built Counselor flow and Director custom-screen flow with approve/return/reject, rubric adjustment and required comments
- Approval flow creates Application Decision for Admit/Hold/Deny, sets Deposit or Cancel dates, fixes Opportunity flow overwriting Deny decided-by field
- Notifications to Director on submit/resubmit and to Counselor on return/reject
- Joey as Director-group counselor: applied without review, flagged 'Applied Without Review'
- Added 'Request Admission Decision' and 'Review Decision Request' buttons to Opportunity and Individual Application layouts and Lightning record pages
- Granted access on Admission Staff, Admin, Exec and System Administrator profiles, after backing up current profile permissions
- Fixed System Administrator profile filename (internal name is 'Admin')

**Open items**
- Deploy to org (not yet deployed)
- Add Joey Hughes to Director group via script in branch (group membership is data)
- Hand-test flows per docs/admission-decision-request.md (no automated tests for flows)
- Check Individual Application button bar after deploy (new button list written for its two layouts)
- Confirm Counselor checkbox interpretation with user (carried from design; user's choice was implemented as Counselor's checkbox worth 1 point)
- Revise design document to v4 (still v3 per prior state; not confirmed done this session)

**Decisions**
- Only Admit, Hold and Deny create an Application Decision record
- Waive Deposit and Withdraw/Cancel only update Opportunity on approval
- Need more info maps to Hold
- Rubric includes 'Counselor supports admission' checkbox worth 1 point; max Total Score 37
- Return reopens request for Counselor; Reject ends it
- Buttons on Lightning record pages as well as all layouts and record types (built on Opportunity and Individual Application)
- Use 'Admit' org value rather than 'Accept'
- Decision Request records private by default, shared to Director group via sharing rule

**Blockers**
- None

**Next**
- Open/refresh PR #1 and review
- Merge to main
- Run a Deploy session to ship to the org
- Add Joey Hughes to the Director group using the branch script
- Hand-test flows using docs/admission-decision-request.md
- Verify Individual Application button bar after deploy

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

I built everything with your choices, and it passed validation against the sandbox. As you asked, nothing was deployed: the org still has no Decision Request object and no Director group. The work is on `feature/admission-decision-request`, with [pull request #1](https://github.com/jhugh0406/ORCA/pull/1) open into main.

**What I built**
- **Decision Request object.** Records are private by default, and a sharing rule lets the Admission Director group read and edit all of them.
  - It has 24 fields: the request details, the 9 rubric scores plus the "Counselor supports admission" checkbox, a Total Score out of 37, and the review details.
  - It also has a tab and three list views, including "Pending Direct

_[summary truncated — see the session record for the full text]_
<!-- orchestrate:session-state:end -->
