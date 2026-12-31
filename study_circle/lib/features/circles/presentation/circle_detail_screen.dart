import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import 'circles_provider.dart';

class CircleDetailScreen extends ConsumerWidget {
  const CircleDetailScreen({
    super.key,
    required this.circleId,
  });

  final String circleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final circles = ref.watch(studyCirclesProvider);
    final circle = circles.where((c) => c.id == circleId).firstOrNull;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (circle == null) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/circles'),
          ),
        ),
        body: const Center(child: Text('Study circle not found.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(circle.subject),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/circles'),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        children: [
          Text(
            circle.name,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(
                avatar: const Icon(Icons.people_outline, size: 18),
                label: Text('${circle.memberCount} members'),
              ),
              Chip(
                avatar: const Icon(Icons.schedule_outlined, size: 18),
                label: Text(circle.availability),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'About this Circle',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    circle.description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const Divider(height: 24),
                  Row(
                    children: [
                      Icon(
                        Icons.event_available_outlined,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Next Session: ${circle.nextSession}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Circle Members (${circle.members.length})',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          if (circle.members.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'No member profiles listed yet.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            )
          else
            Card(
              child: Column(
                children: [
                  for (var i = 0; i < circle.members.length; i++) ...[
                    ListTile(
                      leading: CircleAvatar(
                        backgroundColor: colorScheme.primaryContainer,
                        foregroundColor: colorScheme.onPrimaryContainer,
                        child: Text(
                          circle.members[i].name[0].toUpperCase(),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      title: Text(
                        circle.members[i].name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        '${circle.members[i].department} • ${circle.members[i].year}',
                      ),
                      trailing: Chip(
                        label: Text(circle.members[i].role),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                    if (i < circle.members.length - 1) const Divider(height: 1),
                  ],
                ],
              ),
            ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () => context.go('/notes'),
            icon: const Icon(Icons.description_outlined),
            label: const Text('Shared Notes'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => context.go('/circles/${circle.id}/chat'),
            icon: const Icon(Icons.chat_bubble_outline_rounded),
            label: const Text('Open Group Chat'),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () {
              ref.read(studyCirclesProvider.notifier).toggleJoin(circle.id);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    circle.isJoined
                        ? 'Left ${circle.name}'
                        : 'Joined ${circle.name}!',
                  ),
                ),
              );
            },
            icon: Icon(
              circle.isJoined ? Icons.check_circle_outline : Icons.group_add,
            ),
            label: Text(
              circle.isJoined ? 'Joined (Tap to Leave)' : 'Join Study Circle',
            ),
          ),
        ],
      ),
    );
  }
}
