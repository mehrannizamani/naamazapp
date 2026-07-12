import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/prayer_type.dart';
import '../../providers/dao_providers.dart';
import '../../providers/qaza_providers.dart';
import '../../providers/service_providers.dart';
import '../../providers/session_provider.dart';
import '../../providers/streak_provider.dart';

class QazaManagerScreen extends ConsumerWidget {
  const QazaManagerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final memberId = ref.watch(activeMemberIdProvider);
    if (memberId == null) {
      return const Scaffold(body: Center(child: Text('No active session.')));
    }

    final countsAsync = ref.watch(qazaCountsProvider(memberId));

    Future<void> completeQaza(PrayerType type) async {
      await ref.read(qazaDaoProvider).logCompletion(memberId, type);
      await ref.read(streakBadgeServiceProvider).recompute(memberId);
      ref.invalidate(qazaCountsProvider(memberId));
      ref.invalidate(memberStreakProvider(memberId));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Qaza Manager')),
      body: countsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
        data: (counts) => ListView(
          padding: const EdgeInsets.all(16),
          children: kAllPrayerTypes.map((type) {
            final count = counts[type] ?? 0;
            return Card(
              child: ListTile(
                title: Text(type.label),
                subtitle: Text('Missed: $count'),
                trailing: FilledButton(
                  onPressed: count > 0 ? () => completeQaza(type) : null,
                  child: const Text('Completed Qaza'),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
