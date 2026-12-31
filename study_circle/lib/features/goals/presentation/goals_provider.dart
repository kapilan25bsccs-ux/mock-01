import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/study_goal.dart';

class GoalsNotifier extends Notifier<List<StudyGoal>> {
  @override
  List<StudyGoal> build() {
    return const [
      StudyGoal(
        id: 'g1',
        title: 'Complete Riverpod & GoRouter Lab',
        subject: 'Mobile Engineering',
        targetHours: 5,
        completedHours: 3,
      ),
      StudyGoal(
        id: 'g2',
        title: 'Solve 10 Graph Problems',
        subject: 'Computer Science',
        targetHours: 6,
        completedHours: 4,
      ),
      StudyGoal(
        id: 'g3',
        title: 'Design System Case Study',
        subject: 'Product Design',
        targetHours: 4,
        completedHours: 4,
      ),
    ];
  }

  void addGoal({
    required String title,
    required String subject,
    required int targetHours,
  }) {
    final goal = StudyGoal(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      subject: subject.trim(),
      targetHours: targetHours,
      completedHours: 0,
    );
    state = [goal, ...state];
  }

  void incrementProgress(String id) {
    state = [
      for (final goal in state)
        if (goal.id == id && goal.completedHours < goal.targetHours)
          goal.copyWith(completedHours: goal.completedHours + 1)
        else
          goal,
    ];
  }
}

final goalsProvider = NotifierProvider<GoalsNotifier, List<StudyGoal>>(
  GoalsNotifier.new,
);
