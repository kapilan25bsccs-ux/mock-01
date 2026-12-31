import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/group_session.dart';

class CalendarNotifier extends Notifier<List<GroupSession>> {
  @override
  List<GroupSession> build() {
    final now = DateTime.now();
    return [
      GroupSession(
        id: 's1',
        title: 'Riverpod & GoRouter Deep Dive',
        circleName: 'Flutter & Dart Architecture',
        dateTime: DateTime(now.year, now.month, now.day, 18, 0),
        hostName: 'Alex Rivera',
      ),
      GroupSession(
        id: 's2',
        title: 'Graph Algorithms Mock Interview',
        circleName: 'Algorithms & Problem Solving',
        dateTime: DateTime(now.year, now.month, now.day + 1, 19, 30),
        hostName: 'Elena Rostova',
      ),
    ];
  }

  void scheduleSession({
    required String title,
    required String circleName,
    required DateTime dateTime,
    required String hostName,
  }) {
    final session = GroupSession(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      circleName: circleName,
      dateTime: dateTime,
      hostName: hostName,
    );
    state = [...state, session]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  void toggleReminder(String id) {
    state = [
      for (final session in state)
        if (session.id == id)
          session.copyWith(hasReminder: !session.hasReminder)
        else
          session,
    ];
  }
}

final calendarProvider =
    NotifierProvider<CalendarNotifier, List<GroupSession>>(
  CalendarNotifier.new,
);
