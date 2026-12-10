// Adds Joey Hughes (Executive Director of Admission) to the Admission_Director public group.
// Group membership is data, not metadata, so run this once after deploying the group:
//   sf apex run --target-org <alias> --file scripts/apex/addAdmissionDirectorMember.apex
// Safe to re-run: it skips the insert when he is already a member.
Group directorGroup = [SELECT Id FROM Group WHERE DeveloperName = 'Admission_Director' AND Type = 'Regular' LIMIT 1];
List<User> directors = [SELECT Id FROM User WHERE Name = 'Joey Hughes' AND IsActive = true LIMIT 1];
if (directors.isEmpty()) {
    System.debug('RESULT no active user named Joey Hughes; nothing added');
} else if ([SELECT COUNT() FROM GroupMember WHERE GroupId = :directorGroup.Id AND UserOrGroupId = :directors[0].Id] > 0) {
    System.debug('RESULT already a member; nothing added');
} else {
    insert new GroupMember(GroupId = directorGroup.Id, UserOrGroupId = directors[0].Id);
    System.debug('RESULT added Joey Hughes to Admission_Director');
}
