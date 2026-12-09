// Script test: Director approves (what Flow 3 Approve does) by calling the real apply flow
Map<String,Object> inputs = new Map<String,Object>{'varT_DecisionRequestId'=>'a2Lh8000000t24PEAQ','varT_ApproverId'=>UserInfo.getUserId(),'varT_DirectorComments'=>'Approved in Orchestrate script test'};
Flow.Interview fi = Flow.Interview.createInterview('Autolaunched_Apply_Decision_Request', inputs);
fi.start();
System.debug('RESULT success=' + fi.getVariableValue('varB_Success') + ' error=' + fi.getVariableValue('varT_ErrorMessage') + ' soql=' + Limits.getQueries() + ' dml=' + Limits.getDmlStatements() + ' cpu=' + Limits.getCpuTime());
