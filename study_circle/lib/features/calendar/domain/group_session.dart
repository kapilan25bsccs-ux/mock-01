class GroupSession {
  const GroupSession({
    required this.id,
    required this.title,
    required this.circleName,
    required this.dateTime,
    required this.hostName,
    this.hasReminder = false,
  });

  final String id;
  final String title;
  final String circleName;
  final DateTime dateTime;
  final String hostName;
  final bool hasReminder;

  GroupSession copyWith({
    bool? hasReminder,
  }) {
    return GroupSession(
      id: id,
      title: title,
      circleName: circleName,
      dateTime: dateTime,
      hostName: hostName,
      hasReminder: hasReminder ?? this.hasReminder,
    );
  }
}
