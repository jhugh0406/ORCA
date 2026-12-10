// Script test: mimic Flow 1 save for izabella
Id examId = null;
if (true) {
    PersonExamination ex = new PersonExamination(RecordTypeId='012bn000002qqqzAAA', ContactId='003Pe00001hE5bGIAS',
        AccountId='001Pe00001eCapnIAC', Opportunity__c='006Pe00001Ry9mjIAB', TO_Academic_Rigor__c=3, TO_Co_Curricular_Activities__c=3,
        TO_Extracurricular_Activities__c=3, TO_GPA__c=4, TO_Innovation_Creativity__c=3,
        TO_Personal_Group_Achievements__c=3, TO_Recommendations__c=4, TO_Written_Analytical_Skills__c=3,
        TO_Written_Statement_of_Purpose__c=3, TO_Counselor_Point__c=1, Score=30, VerificationStatus='Not Verified');
    insert ex; examId = ex.Id;
}
Decision_Request__c dr = new Decision_Request__c(Opportunity__c='006Pe00001Ry9mjIAB', Individual_Application__c='0iTPe000000FNh3MAG',
    Person_Examination__c=examId, Requested_Outcome__c='Admit', Status__c='Pending Director Review',
    Requested_By__c=UserInfo.getUserId(), Applied_Without_Review__c=false, Test_Optional__c=true,
    Rationale__c='Orchestrate script test (izabella) 2026-12-09', Interview_Date__c=Date.today());
insert dr;
System.debug('RESULT dr=' + dr.Id + ' exam=' + examId + ' soql=' + Limits.getQueries());
