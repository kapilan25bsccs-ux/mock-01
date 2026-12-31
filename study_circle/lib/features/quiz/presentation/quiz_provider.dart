import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/quiz_question.dart';

final quizQuestionsProvider = Provider<List<QuizQuestion>>((ref) {
  return const [
    QuizQuestion(
      id: 'q1',
      subject: 'Mobile Engineering',
      question:
          'Which Riverpod provider is recommended for synchronous mutable state in Riverpod 2.x?',
      options: [
        'FutureProvider',
        'NotifierProvider',
        'StreamProvider',
        'Provider',
      ],
      correctIndex: 1,
      explanation:
          'NotifierProvider is the modern Riverpod 2.x replacement for StateNotifierProvider.',
    ),
    QuizQuestion(
      id: 'q2',
      subject: 'Computer Science',
      question:
          'What is the average time complexity of binary search on a sorted array?',
      options: [
        'O(n)',
        'O(n log n)',
        'O(log n)',
        'O(1)',
      ],
      correctIndex: 2,
      explanation:
          'Binary search halves the search space on each comparison, giving O(log n).',
    ),
    QuizQuestion(
      id: 'q3',
      subject: 'Product Design',
      question:
          'In Material 3, which ColorScheme constructor generates a full tonal palette from one brand color?',
      options: [
        'ColorScheme.light',
        'ColorScheme.fromSeed',
        'ColorScheme.highContrastLight',
        'ColorScheme.dark',
      ],
      correctIndex: 1,
      explanation:
          'ColorScheme.fromSeed derives accessible primary, secondary, tertiary, and surface tones.',
    ),
  ];
});
