class StudyCircle {
  const StudyCircle({
    required this.id,
    required this.name,
    required this.subject,
    required this.memberCount,
    required this.nextSession,
  });

  final String id;
  final String name;
  final String subject;
  final int memberCount;
  final String nextSession;
}
