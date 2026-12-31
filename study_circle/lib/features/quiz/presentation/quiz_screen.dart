import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import 'quiz_provider.dart';

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _isFinished = false;
  final Map<int, int> _answers = {};

  void _selectOption(int index, int correctIndex) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      _answers[_currentIndex] = index;
      if (index == correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion(int total) {
    if (_currentIndex + 1 < total) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      setState(() {
        _isFinished = true;
      });
    }
  }

  void _restart() {
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _isFinished = false;
      _answers.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final questions = ref.watch(quizQuestionsProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Practice Quiz'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: _isFinished
            ? ListView(
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Icon(
                            Icons.emoji_events_rounded,
                            size: 56,
                            color: colorScheme.primary,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Quiz Complete!',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Score: $_score / ${questions.length} (${((_score / questions.length) * 100).round()}%)',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            onPressed: _restart,
                            icon: const Icon(Icons.refresh),
                            label: const Text('Retake Quiz'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Answer Review',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...List.generate(questions.length, (i) {
                    final q = questions[i];
                    final picked = _answers[i];
                    final isCorrect = picked == q.correctIndex;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    isCorrect
                                        ? Icons.check_circle_rounded
                                        : Icons.cancel_rounded,
                                    color: isCorrect
                                        ? Colors.green
                                        : colorScheme.error,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Q${i + 1}. ${q.question}',
                                      style: theme.textTheme.titleSmall
                                          ?.copyWith(fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              if (picked != null && !isCorrect)
                                Text(
                                  'Your answer: ${q.options[picked]}',
                                  style: TextStyle(color: colorScheme.error),
                                ),
                              Text(
                                'Correct answer: ${q.options[q.correctIndex]}',
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              )
            : Builder(
                builder: (context) {
                  final q = questions[_currentIndex];
                  final hasAnswered = _selectedOption != null;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      LinearProgressIndicator(
                        value: (_currentIndex + 1) / questions.length,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Question ${_currentIndex + 1} of ${questions.length} • ${q.subject}',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        q.question,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ...List.generate(q.options.length, (index) {
                        final isSelected = _selectedOption == index;
                        final isCorrect = index == q.correctIndex;

                        Color? borderColor;
                        Color? fillColor;
                        if (hasAnswered) {
                          if (isCorrect) {
                            borderColor = Colors.green;
                            fillColor = Colors.green.withValues(alpha: 0.12);
                          } else if (isSelected) {
                            borderColor = colorScheme.error;
                            fillColor =
                                colorScheme.error.withValues(alpha: 0.12);
                          }
                        }

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Card(
                            color: fillColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                              side: BorderSide(
                                color: borderColor ?? colorScheme.outlineVariant,
                                width: borderColor != null ? 1.8 : 1,
                              ),
                            ),
                            child: ListTile(
                              title: Text(q.options[index]),
                              leading: CircleAvatar(
                                radius: 14,
                                child: Text(
                                  String.fromCharCode(65 + index),
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                              onTap: () => _selectOption(index, q.correctIndex),
                            ),
                          ),
                        );
                      }),
                      if (hasAnswered) ...[
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(q.explanation),
                        ),
                      ],
                      const Spacer(),
                      FilledButton(
                        onPressed: hasAnswered
                            ? () => _nextQuestion(questions.length)
                            : null,
                        child: Text(
                          _currentIndex + 1 < questions.length
                              ? 'Next Question'
                              : 'Finish Quiz',
                        ),
                      ),
                    ],
                  );
                },
              ),
      ),
    );
  }
}
