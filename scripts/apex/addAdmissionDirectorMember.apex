// Post-deploy step: add Joey Hughes to the Admission Director public group.
// GroupMember is data, not deployable metadata, so it runs after the deploy:
//   sf apex run --file scripts/apex/addAdmissionDirectorMember.apex --target-org <alias>
// Looks the user up by name (no hard-coded Ids) and does nothing if already a member.
Group directorGroup = [SELECT Id FROM Group WHERE DeveloperName = 'Admission_Director' AND Type = 'Regular' LIMIT 1];
User director = [SELECT Id FROM User WHERE Name = 'Joey Hughes' AND IsActive = true LIMIT 1];
List<GroupMember> existing = [SELECT Id FROM GroupMember WHERE GroupId = :directorGroup.Id AND UserOrGroupId = :director.Id LIMIT 1];
if (existing.isEmpty()) {
    insert new GroupMember(GroupId = directorGroup.Id, UserOrGroupId = director.Id);
    System.debug('Added Joey Hughes to Admission Director');
} else {
    System.debug('Joey Hughes is already in Admission Director');
}
