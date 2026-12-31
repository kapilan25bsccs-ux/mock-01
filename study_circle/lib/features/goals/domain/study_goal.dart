class StudyGoal {
  const StudyGoal({
    required this.id,
    required this.title,
    required this.subject,
    required this.targetHours,
    required this.completedHours,
  });

  final String id;
  final String title;
  final String subject;
  final int targetHours;
  final int completedHours;

  double get progress =>
      targetHours == 0 ? 0 : (completedHours / targetHours).clamp(0.0, 1.0);

  bool get isCompleted => completedHours >= targetHours;

  StudyGoal copyWith({
    String? id,
    String? title,
    String? subject,
    int? targetHours,
    int? completedHours,
  }) {
    return StudyGoal(
      id: id ?? this.id,
      title: title ?? this.title,
      subject: subject ?? this.subject,
      targetHours: targetHours ?? this.targetHours,
      completedHours: completedHours ?? this.completedHours,
    );
  }
}
