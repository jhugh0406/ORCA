/*****************************************************************
Name:          CancelRequestFlowsTest
============================================================
Purpose:       Tests the Cancel request automation that has no screens:
               [Autolaunched]: Apply Cancel Request (who may approve,
               what it changes) and the Reject path through
               [Decision Request]: Notify Counselor. Screen flows cannot
               be run from Apex, so their screens are tested by hand.
               Test users: two Salesforce Platform users added to the real Admission_Director and
               Admission_Secondary_Approval public groups, and one
               Chatter Free counselor in neither group.
============================================================
History
-------
VERSION  AUTHOR                 DATE         DETAIL    DESCRIPTION
1.0      Revecast Orchestrate   18/12/2026   Created   Cancel change ADR-026/028
*****************************************************************/
@isTest
private class CancelRequestFlowsTest {

    // Names used by the flows; kept here so a rename shows up in one place
    private static final String APPLY_CANCEL_FLOW = 'Autolaunched_Apply_Cancel_Request';
    private static final String APPLY_DECISION_FLOW = 'Autolaunched_Apply_Decision_Request';
    private static final String DIRECTOR_GROUP = 'Admission_Director';
    private static final String SECONDARY_GROUP = 'Admission_Secondary_Approval';
    private static final String STATUS_PENDING = 'Pending Director Review';
    private static final String STATUS_APPROVED = 'Approved';
    private static final String STATUS_REJECTED = 'Rejected';
    private static final String STAGE_START = 'Application Complete';
    private static final String STAGE_CANCELED = 'Canceled';
    private static final String OUTCOME_CANCEL = 'Cancel';
    private static final Integer BULK_SIZE = 20;

    /*****************************************************************
    Purpose:  Creates one user per role (Director, secondary approver,
              second secondary approver, counselor with no group), puts
              them in the groups, and creates applicant Opportunities.
              Group members are setup records, so they are inserted
              inside System.runAs to avoid a mixed DML error.
    *****************************************************************/
    @testSetup
    static void createData() {
        // Group members need a licence that can join public groups (Salesforce Platform);
        // the counselor is in no group, so a Chatter Free user is enough
        Profile platformProfile = [SELECT Id FROM Profile WHERE Name = 'Standard Platform User' LIMIT 1];
        Profile chatterProfile = [SELECT Id FROM Profile WHERE Name = 'Chatter Free User' LIMIT 1];
        List<User> users = new List<User>{
            buildUser(platformProfile.Id, 'crdir'),
            buildUser(platformProfile.Id, 'crsec'),
            buildUser(chatterProfile.Id, 'crcoun')
        };
        Map<String, Id> groupIds = new Map<String, Id>();
        for (Group approvalGroup : [SELECT Id, DeveloperName FROM Group
                                    WHERE DeveloperName IN (:DIRECTOR_GROUP, :SECONDARY_GROUP)]) {
            groupIds.put(approvalGroup.DeveloperName, approvalGroup.Id);
        }
        System.assertEquals(2, groupIds.size(), 'Both approval groups must exist in the org');

        // Setup objects (User, GroupMember) in their own context
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert users;
            insert new List<GroupMember>{
                new GroupMember(GroupId = groupIds.get(DIRECTOR_GROUP), UserOrGroupId = users[0].Id),
                new GroupMember(GroupId = groupIds.get(SECONDARY_GROUP), UserOrGroupId = users[1].Id)
            };
        }

        // Applicant data: person accounts and Admissions Opportunities
        Id personAccountType = Schema.SObjectType.Account.getRecordTypeInfosByDeveloperName()
            .get('PersonAccount').getRecordTypeId();
        Id admissionsType = Schema.SObjectType.Opportunity.getRecordTypeInfosByDeveloperName()
            .get('Admissions_Opportunity').getRecordTypeId();
        List<Account> applicants = new List<Account>();
        for (Integer i = 0; i < BULK_SIZE; i++) {
            applicants.add(new Account(RecordTypeId = personAccountType, FirstName = 'Cancel',
                                       LastName = 'Applicant ' + i));
        }
        insert applicants;
        // [Opportunity] Update Opportunity Fields copies the term start date into Close Date
        AcademicTerm term = new AcademicTerm(Name = 'Cancel Test Term', StartDate = Date.today().addMonths(6),
                                             EndDate = Date.today().addMonths(10));
        insert term;
        List<Opportunity> opportunities = new List<Opportunity>();
        for (Account applicant : applicants) {
            opportunities.add(new Opportunity(Name = 'Cancel Test ' + applicant.LastName,
                                              AccountId = applicant.Id, RecordTypeId = admissionsType, Academic_Term__c = term.Id,
                                              StageName = STAGE_START, CloseDate = Date.today().addMonths(6)));
        }
        insert opportunities;
    }

    /*****************************************************************
    Purpose:  A Director applies their own Cancel request (the "Cancel
              Now" path). Expect: stage Canceled, Cancel Date today,
              request Approved, no Application Decision created.
    *****************************************************************/
    @isTest
    static void directorAppliesOwnRequest() {
        User director = userByAlias('crdir');
        Opportunity applicant = firstOpportunity();
        Decision_Request__c request = insertRequest(applicant.Id, director.Id, true);
        Integer decisionsBefore = [SELECT COUNT() FROM ApplicationDecision];

        Test.startTest();
        Flow.Interview result = runApply(request.Id, director.Id);
        Test.stopTest();

        System.assertEquals(true, result.getVariableValue('varB_Success'), 'Director should be able to apply their own request: ' + result.getVariableValue('varT_ErrorMessage'));
        assertCanceled(applicant.Id, request.Id, director.Id);
        System.assertEquals(decisionsBefore, [SELECT COUNT() FROM ApplicationDecision], 'Cancel must never create an Application Decision');
    }

    /*****************************************************************
    Purpose:  A secondary approver approves a counselor's request.
              Expect: the Opportunity is canceled.
    *****************************************************************/
    @isTest
    static void secondaryApproverApprovesCounselorRequest() {
        User secondary = userByAlias('crsec');
        User counselor = userByAlias('crcoun');
        Opportunity applicant = firstOpportunity();
        Decision_Request__c request = insertRequest(applicant.Id, counselor.Id, false);

        Test.startTest();
        Flow.Interview result = runApply(request.Id, secondary.Id);
        Test.stopTest();

        System.assertEquals(true, result.getVariableValue('varB_Success'), 'Secondary approver should approve a counselor request: ' + result.getVariableValue('varT_ErrorMessage'));
        assertCanceled(applicant.Id, request.Id, secondary.Id);
    }

    /*****************************************************************
    Purpose:  A secondary approver tries to approve their own request.
              Expect: refused, nothing changed.
    *****************************************************************/
    @isTest
    static void secondaryApproverCannotApproveOwnRequest() {
        User secondary = userByAlias('crsec');
        Opportunity applicant = firstOpportunity();
        Decision_Request__c request = insertRequest(applicant.Id, secondary.Id, false);

        Test.startTest();
        Flow.Interview result = runApply(request.Id, secondary.Id);
        Test.stopTest();

        System.assertEquals(false, result.getVariableValue('varB_Success'), 'Secondary approver must not approve their own request');
        assertUnchanged(applicant.Id, request.Id);
    }

    /*****************************************************************
    Purpose:  A Director's own request was saved but not applied (left
              Pending). A secondary approver approves it. Expect:
              allowed (only their own requests are blocked).
    *****************************************************************/
    @isTest
    static void secondaryApproverApprovesDirectorRequest() {
        User secondary = userByAlias('crsec');
        User director = userByAlias('crdir');
        Opportunity applicant = firstOpportunity();
        Decision_Request__c request = insertRequest(applicant.Id, director.Id, true);

        Test.startTest();
        Flow.Interview result = runApply(request.Id, secondary.Id);
        Test.stopTest();

        System.assertEquals(true, result.getVariableValue('varB_Success'), 'Secondary approver should approve a Director request: ' + result.getVariableValue('varT_ErrorMessage'));
        assertCanceled(applicant.Id, request.Id, secondary.Id);
    }

    /*****************************************************************
    Purpose:  A counselor in neither group, and a blank approver, try to
              apply. Expect: both refused, nothing changed.
    *****************************************************************/
    @isTest
    static void nonApproverIsRefused() {
        User counselor = userByAlias('crcoun');
        Opportunity applicant = firstOpportunity();
        Decision_Request__c request = insertRequest(applicant.Id, counselor.Id, false);

        Test.startTest();
        Flow.Interview counselorResult = runApply(request.Id, counselor.Id);
        Flow.Interview blankResult = runApply(request.Id, null);
        Test.stopTest();

        System.assertEquals(false, counselorResult.getVariableValue('varB_Success'), 'A counselor must not apply a Cancel');
        System.assertEquals(false, blankResult.getVariableValue('varB_Success'), 'A blank approver must not apply a Cancel');
        assertUnchanged(applicant.Id, request.Id);
    }

    /*****************************************************************
    Purpose:  Reject path for 20 requests at once: the Director review
              screen saves Rejected with comments; [Decision Request]:
              Notify Counselor runs. Expect: no error, Opportunities not
              canceled, and the apply step then refuses the Rejected
              requests.
    *****************************************************************/
    @isTest
    static void rejectedRequestsLeaveOpportunitiesUnchanged() {
        User counselor = userByAlias('crcoun');
        User director = userByAlias('crdir');
        List<Decision_Request__c> requests = new List<Decision_Request__c>();
        for (Opportunity applicant : [SELECT Id FROM Opportunity WHERE Name LIKE 'Cancel Test %']) {
            requests.add(buildRequest(applicant.Id, counselor.Id, false));
        }
        System.assertEquals(BULK_SIZE, requests.size(), 'Expected one request per test Opportunity');
        insert requests;
        for (Decision_Request__c request : requests) {
            request.Status__c = STATUS_REJECTED;
            request.Director_Comments__c = 'Not enough reason to cancel';
            request.Reviewed_By__c = director.Id;
            request.Decision_Date__c = Date.today();
        }

        Test.startTest();
        update requests;
        Flow.Interview retry = runApply(requests[0].Id, director.Id);
        Test.stopTest();

        System.assertEquals(false, retry.getVariableValue('varB_Success'), 'A Rejected request must not be applied');
        System.assertEquals(0, [SELECT COUNT() FROM Opportunity WHERE Name LIKE 'Cancel Test %' AND StageName = :STAGE_CANCELED], 'Rejecting must not cancel any Opportunity');
        System.assertEquals(BULK_SIZE, [SELECT COUNT() FROM Decision_Request__c WHERE Status__c = :STATUS_REJECTED], 'All requests should stay Rejected');
    }

    /*****************************************************************
    Purpose:  The admission-decision apply flow must refuse a Cancel
              request and create no Application Decision.
    *****************************************************************/
    @isTest
    static void applyDecisionRequestRefusesCancel() {
        User director = userByAlias('crdir');
        Opportunity applicant = firstOpportunity();
        Decision_Request__c request = insertRequest(applicant.Id, director.Id, true);
        Integer decisionsBefore = [SELECT COUNT() FROM ApplicationDecision];

        Test.startTest();
        Flow.Interview result = Flow.Interview.createInterview(APPLY_DECISION_FLOW, new Map<String, Object>{
            'varT_DecisionRequestId' => request.Id, 'varT_ApproverId' => director.Id });
        result.start();
        Test.stopTest();

        System.assertEquals(false, result.getVariableValue('varB_Success'), 'Apply Decision Request must refuse a Cancel request');
        System.assertEquals(decisionsBefore, [SELECT COUNT() FROM ApplicationDecision], 'No Application Decision may be created');
        assertUnchanged(applicant.Id, request.Id);
    }

    // ---------------------------------------------------------------
    // Helpers
    // ---------------------------------------------------------------

    /*****************************************************************
    Purpose:  Builds a Chatter Free test user with a unique username.
    *****************************************************************/
    private static User buildUser(Id profileId, String alias) {
        String uniqueKey = alias + String.valueOf(Crypto.getRandomInteger()).replace('-', '');
        return new User(ProfileId = profileId, Alias = alias, LastName = 'Cancel ' + alias,
                        Email = alias + '@example.com', Username = uniqueKey + '@cancel.test.ozarks',
                        EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US',
                        LocaleSidKey = 'en_US', TimeZoneSidKey = 'America/Chicago');
    }

    /*****************************************************************
    Purpose:  Returns the test user with the given alias.
    *****************************************************************/
    private static User userByAlias(String alias) {
        return [SELECT Id FROM User WHERE Alias = :alias AND Username LIKE '%@cancel.test.ozarks' LIMIT 1];
    }

    /*****************************************************************
    Purpose:  Returns one test Opportunity.
    *****************************************************************/
    private static Opportunity firstOpportunity() {
        return [SELECT Id FROM Opportunity WHERE Name LIKE 'Cancel Test %' ORDER BY Name LIMIT 1];
    }

    /*****************************************************************
    Purpose:  Builds a pending Cancel request. directorOwn marks a
              Director's own request (Applied Without Review).
    *****************************************************************/
    private static Decision_Request__c buildRequest(Id opportunityId, Id requesterId, Boolean directorOwn) {
        return new Decision_Request__c(Opportunity__c = opportunityId, Requested_Outcome__c = OUTCOME_CANCEL,
                                       Status__c = STATUS_PENDING, Rationale__c = 'Applicant withdrew',
                                       Requested_By__c = requesterId, Applied_Without_Review__c = directorOwn);
    }

    /*****************************************************************
    Purpose:  Inserts one pending Cancel request and returns it.
    *****************************************************************/
    private static Decision_Request__c insertRequest(Id opportunityId, Id requesterId, Boolean directorOwn) {
        Decision_Request__c request = buildRequest(opportunityId, requesterId, directorOwn);
        insert request;
        return request;
    }

    /*****************************************************************
    Purpose:  Runs the Cancel apply step and returns the interview.
    *****************************************************************/
    private static Flow.Interview runApply(Id requestId, Id approverId) {
        Flow.Interview interview = Flow.Interview.createInterview(APPLY_CANCEL_FLOW, new Map<String, Object>{
            'varT_DecisionRequestId' => requestId,
            'varT_ApproverId' => (approverId == null ? '' : String.valueOf(approverId)),
            'varT_DirectorComments' => 'Approved in test' });
        interview.start();
        return interview;
    }

    /*****************************************************************
    Purpose:  Checks the Opportunity is Canceled and the request Approved.
    *****************************************************************/
    private static void assertCanceled(Id opportunityId, Id requestId, Id approverId) {
        Opportunity after = [SELECT StageName, Cancel_Date__c FROM Opportunity WHERE Id = :opportunityId];
        Decision_Request__c request = [SELECT Status__c, Reviewed_By__c, Decision_Date__c, Application_Decision__c
                                       FROM Decision_Request__c WHERE Id = :requestId];
        System.assertEquals(STAGE_CANCELED, after.StageName, 'Stage should be Canceled');
        System.assertEquals(Date.today(), after.Cancel_Date__c, 'Cancel Date should be today');
        System.assertEquals(STATUS_APPROVED, request.Status__c, 'Request should be Approved');
        System.assertEquals(approverId, request.Reviewed_By__c, 'Reviewer should be the approver');
        System.assertEquals(Date.today(), request.Decision_Date__c, 'Decision Date should be today');
        System.assertEquals(null, request.Application_Decision__c, 'No Application Decision may be linked');
    }

    /*****************************************************************
    Purpose:  Checks the Opportunity and request were not changed.
    *****************************************************************/
    private static void assertUnchanged(Id opportunityId, Id requestId) {
        System.assertEquals(STAGE_START, [SELECT StageName FROM Opportunity WHERE Id = :opportunityId].StageName, 'Stage must not change');
        System.assertEquals(STATUS_PENDING, [SELECT Status__c FROM Decision_Request__c WHERE Id = :requestId].Status__c, 'Request must stay pending');
    }
}
