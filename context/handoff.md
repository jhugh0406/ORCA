# Handoff

Notes for whoever picks this up next. Write anything you like outside the block below; Orchestrate
only ever rewrites the block between its markers.

<!-- orchestrate:session-state:start -->
<!-- Written by Orchestrate at the end of each session. Edits inside this block are
     replaced next session; anything OUTSIDE it is yours and is never touched. -->
### Engagement state — 2026-12-10
**Status:** blocked — ━━ Build status (auto-checked from tool results — deploy = sf CLI exit, not runtime effect) ━━ • Code committed: yes (branch feature/admiss…

**Done this session**
- ━━ Build status (auto-checked from tool results — deploy = sf CLI exit, not runtime effect) ━━ • Code committed: yes (branch feature/admission-decision-v4) • Pushed to GitHub: yes • Validated (sf deploy validate): yes • Deployed to org: no…

**Open items**
- PR #15 review of Screen_Flow_Review_Decision_Request (v8) and Screen_Flow_Request_Admission_Decision (v6) not yet performed
- Must-fix 3: production Person Examination flow v2 needs retrieve and diff, then merge
- Must-fix 4: Opportunity layout and two Lightning pages need production retrieve; add only the button
- Hand tests on sandbox: direct edit refused, return and resubmit works, Secondary self-approval blocked, Joey approval works
- Add Joey Hughes to Admission_Director after deploy; referenced script not in repo
- Should-fix items from PR #14 review remain open
- Production state of Admission Reports folder, groups, exam field unverified; sandbox sharing of reports folder unchecked
- Glendon's fixes (ac3e080) not yet deployed to sandbox

**Decisions**
- Rebecca is backup approver for Tom Justice and Morgan Douglas
- Whoever acts first decides; second reviewer stops once request is no longer pending
- Amy Zamaripas, Rebecca Willems and Patti Schuh form the Secondary group; Joey Hughes is the sole Director
- Amy's own requests go for review instead of Applied Without Review
- Secondary Decision Approver field deleted (recoverable 15 days); delete package kept separate
- New-request notices go to the Director only
- Screen flow finds applicant's Admissions application by record type, not Category; no hard-coded record ID
- System Administrator allowed through Request flow so Joey and Patti are not locked out

**Blockers**
- Joseph's GitHub has no access to gjenkins-glitch/revecast-orchestrate, so PR #15 flow files cannot be read
- Deploy of Glendon's fixes to sandbox awaits Joey's go-ahead, which blocks hand tests
- Items 3 and 4 need production retrieve before they can be fixed
- Deploy session cannot run to production until hand tests pass and PR is merged

**Next**
- Pick a way to unblock PR #15 review: grant repo access, push branch to jhugh0406/ORCA, attach the two flow XML files, or review the sandbox copy in uozarks--revecast
- Once code is available, check v8 CASESAFEID on both sides, re-check on apply path, and Secondary self-approval gating
- Once code is available, check v6 RecordType lookup for zero results, SobjectType/DeveloperName filter, and multiple-application ambiguity
- Get Joey's answer on deploying ac3e080 to sandbox
- Grant Joseph GitHub access to gjenkins-glitch/revecast-orchestrate, or have Glendon confirm PR #14 contents
- Ask Joey Hughes to retrieve production Person Examination flow, Opportunity layout and two Lightning pages
- Run hand tests on sandbox once deployed
- Review and merge PR #14 into main; then Deploy session to production

**Checked live on 2026-12-10:** the repository
### Last session — 2026-12-10
| | |
|---|---|
| Type | BUILD |
| Outcome | COMPLETED |
| Branch | `main` |
| Name | Admission Decision Screen Flow V2 |
| Session | `d581e4d6-04a7-4c2c-82f9-92b7f7cb2777` |
**In its own words (excerpt):**
━━ Build status (auto-checked from tool results — deploy = sf CLI exit, not runtime effect) ━━
• Code committed: yes (branch feature/admission-decision-v4)
• Pushed to GitHub: yes
• Validated (sf deploy validate): yes
• Deployed to org: no deploy in this session run — if an earlier run deployed, verify in the target org
Next: open/refresh the PR → review → merge to main → run a Deploy session to ship. This work is NOT live yet.
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

PR #2 now has all three parts you asked for, so the missing Director group no longer blocks a production deploy. I pushed one commit, **32a26d0**, to `feature/admission-decision-v4` and confirmed that GitHub's copy of the branch now ends at that commit.

**What I added (copied from the sandbox)**
- **Admission_Director group.** Joey's membership is data, not code, so it doesn't travel with the group. I added the script the group's description mentions, `scripts/apex/addAdmissionDirectorMember.apex`. It was never in the repo before. Run it once after deploying; running it again does no harm.
- **PersonExamination.Opportunity__c** with its access on the five profiles:
  - Admin, Admission Admin, Admission Exec a

_[summary truncated — see the session record for the full text]_
<!-- orchestrate:session-state:end -->
