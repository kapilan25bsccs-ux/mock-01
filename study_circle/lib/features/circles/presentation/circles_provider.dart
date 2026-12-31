import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/circle_member.dart';
import '../domain/study_circle.dart';

class StudyCirclesNotifier extends Notifier<List<StudyCircle>> {
  @override
  List<StudyCircle> build() {
    return const [
      StudyCircle(
        id: '1',
        name: 'Flutter & Dart Architecture',
        subject: 'Mobile Engineering',
        memberCount: 14,
        nextSession: 'Today, 6:00 PM',
        availability: 'Weekdays 6:00–8:00 PM',
        description:
            'Deep dive into Riverpod, GoRouter, and clean feature-first Flutter architecture.',
        members: const [
          CircleMember(
            id: 'm1',
            name: 'Alex Rivera',
            role: 'Host',
            department: 'Computer Science',
            year: '3rd Year',
          ),
          CircleMember(
            id: 'm2',
            name: 'Priya Nair',
            role: 'Member',
            department: 'Software Engineering',
            year: '2nd Year',
          ),
          CircleMember(
            id: 'm3',
            name: 'Marcus Chen',
            role: 'Member',
            department: 'Computer Science',
            year: '4th Year',
          ),
        ],
        isJoined: true,
      ),
      StudyCircle(
        id: '2',
        name: 'Algorithms & Problem Solving',
        subject: 'Computer Science',
        memberCount: 22,
        nextSession: 'Tomorrow, 7:30 PM',
        availability: 'Evenings & Weekends',
        description:
            'Weekly coding practice covering graphs, dynamic programming, and mock interviews.',
        members: const [
          CircleMember(
            id: 'm4',
            name: 'Elena Rostova',
            role: 'Host',
            department: 'Computer Science',
            year: '4th Year',
          ),
          CircleMember(
            id: 'm5',
            name: 'Samir Patel',
            role: 'Member',
            department: 'Data Science',
            year: '3rd Year',
          ),
        ],
      ),
      StudyCircle(
        id: '3',
        name: 'UI/UX Design Systems',
        subject: 'Product Design',
        memberCount: 9,
        nextSession: 'Sat, 11:00 AM',
        availability: 'Weekend Mornings',
        description:
            'Collaborative critiques on typography, color tokens, and Material 3 components.',
      ),
    ];
  }

  void createCircle({
    required String name,
    required String subject,
    required String nextSession,
    String availability = 'Flexible',
    String description = 'Peer-led study group.',
  }) {
    final newCircle = StudyCircle(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name.trim(),
      subject: subject.trim(),
      memberCount: 1,
      nextSession: nextSession.trim(),
      availability: availability.trim(),
      description: description.trim(),
      isJoined: true,
    );
    state = [newCircle, ...state];
  }

  void toggleJoin(String id) {
    state = [
      for (final circle in state)
        if (circle.id == id)
          circle.copyWith(
            isJoined: !circle.isJoined,
            memberCount:
                circle.isJoined ? circle.memberCount - 1 : circle.memberCount + 1,
          )
        else
          circle,
    ];
  }
}

final studyCirclesProvider =
    NotifierProvider<StudyCirclesNotifier, List<StudyCircle>>(
  StudyCirclesNotifier.new,
);
