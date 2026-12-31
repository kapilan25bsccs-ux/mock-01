import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/study_circle.dart';

final studyCirclesProvider = Provider<List<StudyCircle>>((ref) {
  return const [
    StudyCircle(
      id: '1',
      name: 'Flutter & Dart Architecture',
      subject: 'Mobile Engineering',
      memberCount: 14,
      nextSession: 'Today, 6:00 PM',
    ),
    StudyCircle(
      id: '2',
      name: 'Algorithms & Problem Solving',
      subject: 'Computer Science',
      memberCount: 22,
      nextSession: 'Tomorrow, 7:30 PM',
    ),
    StudyCircle(
      id: '3',
      name: 'UI/UX Design Systems',
      subject: 'Product Design',
      memberCount: 9,
      nextSession: 'Sat, 11:00 AM',
    ),
  ];
});
