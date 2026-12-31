import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/leaderboard_entry.dart';

final leaderboardProvider = Provider<List<LeaderboardEntry>>((ref) {
  final entries = [
    const LeaderboardEntry(
      id: 'l1',
      name: 'Elena Rostova',
      department: 'Computer Science',
      points: 940,
      notesShared: 14,
      answersGiven: 38,
    ),
    const LeaderboardEntry(
      id: 'l2',
      name: 'Alex Rivera',
      department: 'Computer Science',
      points: 865,
      notesShared: 11,
      answersGiven: 31,
    ),
    const LeaderboardEntry(
      id: 'l3',
      name: 'Priya Nair',
      department: 'Software Engineering',
      points: 790,
      notesShared: 9,
      answersGiven: 27,
    ),
    const LeaderboardEntry(
      id: 'l4',
      name: 'Marcus Chen',
      department: 'Computer Science',
      points: 650,
      notesShared: 7,
      answersGiven: 19,
    ),
    const LeaderboardEntry(
      id: 'l5',
      name: 'Samir Patel',
      department: 'Data Science',
      points: 580,
      notesShared: 6,
      answersGiven: 15,
    ),
  ];

  entries.sort((a, b) => b.points.compareTo(a.points));
  return entries;
});
