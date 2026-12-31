import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../circles/presentation/circles_provider.dart';
import '../../notes/presentation/notes_provider.dart';

class LeaderDashboardScreen extends ConsumerStatefulWidget {
  const LeaderDashboardScreen({super.key});

  @override
  ConsumerState<LeaderDashboardScreen> createState() =>
      _LeaderDashboardScreenState();
}

class _LeaderDashboardScreenState extends ConsumerState<LeaderDashboardScreen> {
  final List<({String subject, String question})> _guidedQuestions = [
    (
      subject: 'Mobile Engineering',
      question:
          'When would you choose NotifierProvider over FutureProvider in Riverpod?',
    ),
    (
      subject: 'Computer Science',
      question:
          'How does BFS differ from Dijkstra when edge weights are non-uniform?',
    ),
    (
      subject: 'Product Design',
      question:
          'What contrast ratio should body text meet for accessibility compliance?',
    ),
  ];

  void _showAddQuestionDialog() {
    final controller = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Guided Question'),
        content: TextField(
          controller: controller,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: 'Enter a discussion prompt for students...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final text = controller.text.trim();
              if (text.isNotEmpty) {
                setState(() {
                  _guidedQuestions.insert(
                    0,
                    (subject: 'General', question: text),
                  );
                });
              }
              Navigator.of(context).pop();
            },
            child: const Text('Post'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final circles = ref.watch(studyCirclesProvider);
    final notes = ref.watch(notesProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final totalMembers =
        circles.fold<int>(0, (sum, c) => sum + c.memberCount);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Leader Dashboard'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        children: [
          Row(
            children: [
              Expanded(
                child: _MetricCard(
                  icon: Icons.people_outline,
                  label: 'Active Students',
                  value: '$totalMembers',
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _MetricCard(
                  icon: Icons.groups_outlined,
                  label: 'Study Circles',
                  value: '${circles.length}',
                  color: Colors.teal,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _MetricCard(
                  icon: Icons.description_outlined,
                  label: 'Shared Notes',
                  value: '${notes.length}',
                  color: colorScheme.tertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Recent Student Activity',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: const [
                ListTile(
                  leading: CircleAvatar(child: Text('P')),
                  title: Text('Priya Nair shared a note'),
                  subtitle: Text('Flutter & Dart Architecture • 15m ago'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: CircleAvatar(child: Text('M')),
                  title: Text('Marcus Chen completed Practice Quiz'),
                  subtitle: Text('Score: 3/3 • 1h ago'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: CircleAvatar(child: Text('E')),
                  title: Text('Elena Rostova hosted a session'),
                  subtitle: Text('Algorithms & Problem Solving • 3h ago'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Guided Questions',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          ..._guidedQuestions.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: Icon(
                    Icons.lightbulb_outline_rounded,
                    color: colorScheme.primary,
                  ),
                  title: Text(item.question),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(item.subject),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddQuestionDialog,
        icon: const Icon(Icons.add_comment_outlined),
        label: const Text('Add Question'),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 6),
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              textAlign: TextAlign.center,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
