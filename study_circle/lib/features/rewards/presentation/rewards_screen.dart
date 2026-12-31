import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import 'rewards_provider.dart';

class RewardsScreen extends ConsumerWidget {
  const RewardsScreen({super.key});

  String _tierLabel(int points) {
    if (points >= 200) return 'Study Champion';
    if (points >= 100) return 'Peer Mentor';
    return 'Active Contributor';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activities = ref.watch(rewardsProvider);
    final totalPoints = ref.watch(totalRewardPointsProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reward Points'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colorScheme.primary, colorScheme.tertiary],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _tierLabel(totalPoints),
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colorScheme.onPrimary.withValues(alpha: 0.85),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$totalPoints pts',
                  style: theme.textTheme.headlineLarge?.copyWith(
                    color: colorScheme.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Earned from notes, sessions, and peer help',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onPrimary.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Earn More Points',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ActionChip(
                avatar: const Icon(Icons.description_outlined, size: 18),
                label: const Text('Share Note (+25)'),
                onPressed: () => ref.read(rewardsProvider.notifier).awardPoints(
                      title: 'Shared Study Note',
                      points: 25,
                    ),
              ),
              ActionChip(
                avatar: const Icon(Icons.question_answer_outlined, size: 18),
                label: const Text('Help a Peer (+15)'),
                onPressed: () => ref.read(rewardsProvider.notifier).awardPoints(
                      title: 'Helped a Peer in Chat',
                      points: 15,
                    ),
              ),
              ActionChip(
                avatar: const Icon(Icons.groups_outlined, size: 18),
                label: const Text('Host Session (+30)'),
                onPressed: () => ref.read(rewardsProvider.notifier).awardPoints(
                      title: 'Hosted Group Session',
                      points: 30,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Contribution History',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          ...activities.map((activity) {
            final dateLabel = DateFormat.MMMd().add_jm().format(
                  activity.timestamp,
                );
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: colorScheme.primaryContainer,
                    foregroundColor: colorScheme.onPrimaryContainer,
                    child: const Icon(Icons.stars_rounded),
                  ),
                  title: Text(
                    activity.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(dateLabel),
                  trailing: Text(
                    '+${activity.points} pts',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
