class StudyNote {
  const StudyNote({
    required this.id,
    required this.title,
    required this.subject,
    required this.authorName,
    required this.content,
    required this.uploadedAt,
    required this.fileSizeLabel,
  });

  final String id;
  final String title;
  final String subject;
  final String authorName;
  final String content;
  final DateTime uploadedAt;
  final String fileSizeLabel;
}
