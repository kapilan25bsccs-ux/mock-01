class TimetableEntry {
  const TimetableEntry({
    required this.id,
    required this.day,
    required this.timeRange,
    required this.title,
    required this.subject,
    required this.location,
  });

  final String id;
  final String day;
  final String timeRange;
  final String title;
  final String subject;
  final String location;
}
