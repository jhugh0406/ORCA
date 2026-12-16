# Gotchas

Things that will bite you on this project. Append; do not delete.

- Decision_Request__c EXISTS in uozarks--revecast (verified 2026-12-15 by EntityDefinition query, 23 fields, 23 records). An earlier session wrongly reported it missing after a name search for generic terms. Search with `QualifiedApiName LIKE '%Request%'` and `Label LIKE '%Decision%'` separately; the tool rejects OR in this query.

- Flow conflicts for a new Requested_Outcome__c = Cancel (verified 2026-12-15 by reading the active flow definitions on uozarks--revecast):
  - `[Autolaunched]: Apply Decision Request` (Autolaunched_Apply_Decision_Request) copies Requested_Outcome__c straight into ApplicationDecision.ApplicationDecision. It only branches on "Deny". A Cancel request that reaches it would create an Application Decision with value Cancel (breaks the "Cancel must not touch Application Decision" rule) or fail. Needs a Cancel branch before the create. It also requires Individual_Application__c, and stops unless Status is Pending Director Review.
  - `[Screen Flow]: Request Admission Decision` only offers Admit/Hold/Deny choices, allows stages Application Complete and Hold only, and calls the Apply flow as a subflow.
  - `[Screen Flow]: Review Decision Request` calls the same Apply flow on Approve, so Cancel would reach it too.
  - Notify Director, Notify Counselor and Notify Admission Office merge Requested_Outcome__c into text and use no outcome branching, so they work for Cancel. Notify Admission Office text says "admission decision approved/applied".
  - Unconfirmed: the full Requested Outcome picklist values (Tooling CustomField query returned no rows); the picklist change itself has not been made (Design sessions cannot change metadata).

- Cancel build verified live 2026-12-16 by a rolled-back Apex test on uozarks--revecast (session 7d44f32b). Apply Decision Request refuses Requested Outcome = Cancel and creates 0 Application Decisions. Apply Cancel Request sets the stage to Canceled with Cancel Date = today and the request to Approved, and creates no Application Decision. Re-running it on an Approved request is refused. Inserting a Cancel value succeeded, so the picklist value is live. Screens, emails, the bell and button visibility were NOT tested. Code is in PR #3 (feature/cancel-request). PR #2 (feature/admission-decision-v4) holds the same Decision Request object and flows, so the two may overlap when both merge.
- Quick action descriptions are capped at 255 characters. A longer one fails validation and also fails every FlexiPage that uses the action (seen in the validate on 2026-12-16).

- 2026-12-16 (session 7d44f32b): Review Decision Request (v10, Active in uozarks--revecast, deploy 0Afh8000000earBCAQ) now runs Screen_Flow_Cancel_Director_Review as a subflow for Cancel requests. The old stop screen and link were removed. Verified by retrieving the active flow from the org. The click-through from the Review button has NOT been tested. Commit 97bc9ae on feature/cancel-request (PR #3).
