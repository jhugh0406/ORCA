// Read-only checks, everything rolled back
Savepoint sp = Database.setSavepoint();
Database.SaveResult r = Database.insert(new PersonExamination(RecordTypeId='012bn000002qqqzAAA', ContactId='003Pe00001ha6jxIAA', AccountId='001Pe00001eYCf8IAG', Opportunity__c='006Pe00001SHKWLIA5'), false);
System.debug('RESULT duplicateExam success=' + r.isSuccess() + ' ' + (r.isSuccess() ? '' : r.getErrors()[0].getMessage()));
Database.rollback(sp);
// Applying an already-approved request must do nothing
Flow.Interview fi = Flow.Interview.createInterview('Autolaunched_Apply_Decision_Request', new Map<String,Object>{'varT_DecisionRequestId'=>'a2Lh8000000t1WNEAY','varT_ApproverId'=>UserInfo.getUserId()});
fi.start();
System.debug('RESULT reapply success=' + fi.getVariableValue('varB_Success') + ' error=' + fi.getVariableValue('varT_ErrorMessage'));
Database.rollback(sp);
try { Messaging.reserveSingleEmailCapacity(1); System.debug('RESULT email deliverability ON'); }
catch (Exception e) { System.debug('RESULT email deliverability OFF: ' + e.getMessage()); }
