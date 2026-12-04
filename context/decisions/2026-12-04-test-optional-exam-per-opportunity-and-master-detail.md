# ADR-014 — One Test Optional exam per Opportunity; Decision Request is a master-detail child of Individual Application

**Date:** 2026-12-04 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** the Individual Application lookup on Decision_Request__c (PR #1 first build); refines ADR-013

## Decision
1. The Counselor's rubric is written to the Test Optional PersonExamination at submit with Verification Status 'Not Verified'. The Director edits the same record; Approve sets 'Accepted', Reject sets 'Rejected', Return leaves it for the Counselor.
2. PersonExamination gets a new Opportunity lookup. Only one Test Optional exam may exist per Opportunity. The flow updates the exam already linked to the Opportunity; otherwise it uses the applicant's most recent Test Optional exam (creating one only if none exists).
3. The exam does NOT set the Individual Application field — it matches existing records (Contact + Account only), plus the new Opportunity link.
4. Decision_Request__c is a master-detail child of IndividualApplication (not a lookup). The 'Decision Requests' related list is added to both Individual Application layouts.

## Consequences
- Decision Request sharing becomes Controlled by Parent: the Admission Director owner-based sharing rule and the Private OWD no longer apply; Director access follows Individual Application access.
- Every Decision Request must have an Individual Application; deleting the application deletes its requests.
