// Mimic Flow 3 Reject: request Rejected, exam Rejected, no Verification Date
update new Decision_Request__c(Id='a2Lh8000000t1WOEAY', Status__c='Rejected', Reviewed_By__c=UserInfo.getUserId(), Director_Comments__c='Rejected in Orchestrate script test');
update new PersonExamination(Id='0hSh800000000EYEAY', VerificationStatus='Rejected');
System.debug('RESULT rejected soql=' + Limits.getQueries());
