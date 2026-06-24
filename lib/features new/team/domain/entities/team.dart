class Team {
  final String id;
  final String managerId;
  final String managerName;
  final int membersCount;
  final DateTime? modifiedAt;

  Team({
    required this.id,
    required this.managerId,
    required this.managerName,
    this.membersCount = 0,
    this.modifiedAt,
  });
}
