import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/timetable_entry.dart';

class TimetableNotifier extends Notifier<List<TimetableEntry>> {
  @override
  List<TimetableEntry> build() {
    return const [
      TimetableEntry(
        id: 't1',
        day: 'Mon',
        timeRange: '09:00 – 10:30 AM',
        title: 'Mobile App Architecture Lecture',
        subject: 'Mobile Engineering',
        location: 'Room 304',
      ),
      TimetableEntry(
        id: 't2',
        day: 'Mon',
        timeRange: '06:00 – 07:30 PM',
        title: 'Flutter Study Circle',
        subject: 'Mobile Engineering',
        location: 'Online • Link',
      ),
      TimetableEntry(
        id: 't3',
        day: 'Tue',
        timeRange: '11:00 – 12:30 PM',
        title: 'Algorithms & Graph Theory',
        subject: 'Computer Science',
        location: 'Lab 2',
      ),
      TimetableEntry(
        id: 't4',
        day: 'Wed',
        timeRange: '02:00 – 03:30 PM',
        title: 'UI/UX Critique Session',
        subject: 'Product Design',
        location: 'Design Studio',
      ),
    ];
  }

  void addEntry({
    required String day,
    required String timeRange,
    required String title,
    required String subject,
    required String location,
  }) {
    final entry = TimetableEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      day: day,
      timeRange: timeRange.trim(),
      title: title.trim(),
      subject: subject.trim(),
      location: location.trim(),
    );
    state = [...state, entry];
  }
}

final timetableProvider =
    NotifierProvider<TimetableNotifier, List<TimetableEntry>>(
  TimetableNotifier.new,
);
