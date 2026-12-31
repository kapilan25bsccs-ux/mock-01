import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/subject_item.dart';

final subjectsProvider = Provider<List<SubjectItem>>((ref) {
  return const [
    SubjectItem(
      id: 'mobile',
      name: 'Mobile Engineering',
      icon: Icons.phone_android_rounded,
      color: Color(0xFF4F46E5),
      circleCount: 8,
    ),
    SubjectItem(
      id: 'cs',
      name: 'Computer Science',
      icon: Icons.code_rounded,
      color: Color(0xFF0D9488),
      circleCount: 12,
    ),
    SubjectItem(
      id: 'design',
      name: 'Product Design',
      icon: Icons.palette_rounded,
      color: Color(0xFFDB2777),
      circleCount: 5,
    ),
    SubjectItem(
      id: 'math',
      name: 'Mathematics',
      icon: Icons.calculate_rounded,
      color: Color(0xFFD97706),
      circleCount: 9,
    ),
    SubjectItem(
      id: 'data',
      name: 'Data Science',
      icon: Icons.analytics_rounded,
      color: Color(0xFF2563EB),
      circleCount: 7,
    ),
    SubjectItem(
      id: 'literature',
      name: 'Literature',
      icon: Icons.menu_book_rounded,
      color: Color(0xFF7C3AED),
      circleCount: 4,
    ),
  ];
});

class SelectedSubjectNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String id) {
    state = state == id ? null : id;
  }
}

final selectedSubjectProvider =
    NotifierProvider<SelectedSubjectNotifier, String?>(
  SelectedSubjectNotifier.new,
);
