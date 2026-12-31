class LeaderboardEntry {
  const LeaderboardEntry({
    required this.id,
    required this.name,
    required this.department,
    required this.points,
    required this.notesShared,
    required this.answersGiven,
  });

  final String id;
  final String name;
  final String department;
  final int points;
  final int notesShared;
  final int answersGiven;
}
