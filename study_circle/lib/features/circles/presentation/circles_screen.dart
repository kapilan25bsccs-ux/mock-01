import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../subjects/presentation/subjects_provider.dart';
import 'circles_provider.dart';

class CirclesScreen extends ConsumerStatefulWidget {
  const CirclesScreen({super.key});

  @override
  ConsumerState<CirclesScreen> createState() => _CirclesScreenState();
}

class _CirclesScreenState extends ConsumerState<CirclesScreen> {
  String _selectedFilter = 'All';

  void _showCreateSheet(BuildContext context, List<String> subjectNames) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => _CreateCircleSheet(
        subjects: subjectNames,
        onCreate: (name, subject, nextSession) {
          ref.read(studyCirclesProvider.notifier).createCircle(
                name: name,
                subject: subject,
                nextSession: nextSession,
              );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final circles = ref.watch(studyCirclesProvider);
    final subjects = ref.watch(subjectsProvider);
    final subjectNames = subjects.map((s) => s.name).toList();
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final filteredCircles = _selectedFilter == 'All'
        ? circles
        : circles.where((c) => c.subject == _selectedFilter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Study Circles'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.defaultPadding,
                vertical: 8,
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: const Text('All'),
                    selected: _selectedFilter == 'All',
                    onSelected: (_) => setState(() => _selectedFilter = 'All'),
                  ),
                ),
                ...subjectNames.map(
                  (name) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(name),
                      selected: _selectedFilter == name,
                      onSelected: (_) =>
                          setState(() => _selectedFilter = name),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filteredCircles.isEmpty
                ? Center(
                    child: Text(
                      'No study circles for $_selectedFilter yet.',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(AppConstants.defaultPadding),
                    itemCount: filteredCircles.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final circle = filteredCircles[index];
                      return Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(16),
                          leading: CircleAvatar(
                            backgroundColor: colorScheme.primaryContainer,
                            foregroundColor: colorScheme.onPrimaryContainer,
                            child: Text(
                              circle.name[0].toUpperCase(),
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          title: Text(
                            circle.name,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              '${circle.subject} • ${circle.memberCount} members\n${circle.availability} • ${circle.nextSession}',
                            ),
                          ),
                          trailing: circle.isJoined
                              ? const Chip(
                                  label: Text('Joined'),
                                  visualDensity: VisualDensity.compact,
                                )
                              : const Icon(Icons.chevron_right),
                          onTap: () => context.go('/circles/${circle.id}'),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateSheet(context, subjectNames),
        icon: const Icon(Icons.add),
        label: const Text('Create Circle'),
      ),
    );
  }
}

class _CreateCircleSheet extends StatefulWidget {
  const _CreateCircleSheet({
    required this.subjects,
    required this.onCreate,
  });

  final List<String> subjects;
  final void Function(String name, String subject, String nextSession) onCreate;

  @override
  State<_CreateCircleSheet> createState() => _CreateCircleSheetState();
}

class _CreateCircleSheetState extends State<_CreateCircleSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _sessionController = TextEditingController(text: 'Tomorrow, 5:00 PM');
  late String _selectedSubject;

  @override
  void initState() {
    super.initState();
    _selectedSubject =
        widget.subjects.isNotEmpty ? widget.subjects.first : 'Computer Science';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _sessionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + bottomInset),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Create Study Circle',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Circle / Class Name',
                  hintText: 'e.g. CS101 Exam Prep',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().length < 3)
                    ? 'Enter a circle name (min 3 characters)'
                    : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _selectedSubject,
                decoration: const InputDecoration(
                  labelText: 'Subject',
                  border: OutlineInputBorder(),
                ),
                items: widget.subjects
                    .map(
                      (s) => DropdownMenuItem(value: s, child: Text(s)),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedSubject = value);
                  }
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _sessionController,
                decoration: const InputDecoration(
                  labelText: 'Next Session',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Enter next session time'
                    : null,
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;
                  widget.onCreate(
                    _nameController.text,
                    _selectedSubject,
                    _sessionController.text,
                  );
                  Navigator.of(context).pop();
                },
                child: const Text('Create Group'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
