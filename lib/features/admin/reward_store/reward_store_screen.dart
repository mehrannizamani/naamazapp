import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../providers/dao_providers.dart';
import '../../../providers/rewards_providers.dart';
import 'reward_form_dialog.dart';

class RewardStoreScreen extends ConsumerWidget {
  const RewardStoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rewardsAsync = ref.watch(activeRewardsProvider);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => showDialog(
          context: context,
          builder: (_) => const RewardFormDialog(),
        ),
        child: const Icon(Icons.add),
      ),
      body: rewardsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
        data: (rewards) {
          if (rewards.isEmpty) {
            return const Center(
              child: Text('No rewards yet. Tap + to add one.'),
            );
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: rewards.map((reward) {
              return Card(
                child: ListTile(
                  title: Text(reward.name),
                  subtitle: Text('${reward.pointsThreshold} points'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => ref
                        .read(rewardsDaoProvider)
                        .deactivateReward(reward.id),
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
