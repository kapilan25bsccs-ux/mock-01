import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/reward_activity.dart';

class RewardsNotifier extends Notifier<List<RewardActivity>> {
  @override
  List<RewardActivity> build() {
    final now = DateTime.now();
    return [
      RewardActivity(
        id: 'r1',
        title: 'Shared Riverpod Cheat Sheet',
        points: 25,
        timestamp: now.subtract(const Duration(hours: 3)),
      ),
      RewardActivity(
        id: 'r2',
        title: 'Hosted Flutter Architecture Session',
        points: 30,
        timestamp: now.subtract(const Duration(days: 1)),
      ),
      RewardActivity(
        id: 'r3',
        title: 'Answered 3 Peer Questions',
        points: 15,
        timestamp: now.subtract(const Duration(days: 2)),
      ),
    ];
  }

  void awardPoints({
    required String title,
    required int points,
  }) {
    final activity = RewardActivity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      points: points,
      timestamp: DateTime.now(),
    );
    state = [activity, ...state];
  }
}

final rewardsProvider =
    NotifierProvider<RewardsNotifier, List<RewardActivity>>(
  RewardsNotifier.new,
);

final totalRewardPointsProvider = Provider<int>((ref) {
  final activities = ref.watch(rewardsProvider);
  return activities.fold<int>(0, (sum, item) => sum + item.points);
});
