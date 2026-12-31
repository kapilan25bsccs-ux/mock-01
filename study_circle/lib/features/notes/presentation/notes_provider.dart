import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/study_note.dart';

class NotesNotifier extends Notifier<List<StudyNote>> {
  @override
  List<StudyNote> build() {
    final now = DateTime.now();
    return [
      StudyNote(
        id: 'n1',
        title: 'Riverpod State Management Cheat Sheet',
        subject: 'Mobile Engineering',
        authorName: 'Alex Rivera',
        content:
            'Use NotifierProvider for synchronous mutable state and AsyncNotifierProvider for async data fetching. Always keep business logic inside notifiers.',
        uploadedAt: now.subtract(const Duration(hours: 3)),
        fileSizeLabel: '1.2 MB',
      ),
      StudyNote(
        id: 'n2',
        title: 'Dynamic Programming Patterns',
        subject: 'Computer Science',
        authorName: 'Elena Rostova',
        content:
            '1. Identify overlapping subproblems.\n2. Define the state transition.\n3. Choose memoization (top-down) or tabulation (bottom-up).',
        uploadedAt: now.subtract(const Duration(days: 1)),
        fileSizeLabel: '840 KB',
      ),
    ];
  }

  void uploadNote({
    required String title,
    required String subject,
    required String authorName,
    required String content,
  }) {
    final note = StudyNote(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      subject: subject.trim(),
      authorName: authorName.trim(),
      content: content.trim(),
      uploadedAt: DateTime.now(),
      fileSizeLabel: '${(content.length / 100 + 0.4).toStringAsFixed(1)} KB',
    );
    state = [note, ...state];
  }
}

final notesProvider = NotifierProvider<NotesNotifier, List<StudyNote>>(
  NotesNotifier.new,
);
