import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/date_utils.dart';
import '../../../domain/models/prayer_status.dart';
import '../../../providers/dao_providers.dart';
import '../../../providers/members_providers.dart';

class FamilyReportScreen extends ConsumerWidget {
  const FamilyReportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final membersAsync = ref.watch(activeMembersProvider);

    return membersAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => Center(child: Text('Error: $e')),
      data: (members) {
        if (members.isEmpty) {
          return const Center(child: Text('No members yet.'));
        }
        return ListView(
          padding: const EdgeInsets.all(16),
          children: members.map((member) {
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      member.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    _WeeklyCompletion(memberId: member.id),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class _WeeklyCompletion extends ConsumerWidget {
  final String memberId;

  const _WeeklyCompletion({required this.memberId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dao = ref.watch(prayerRecordsDaoProvider);
    final today = PrayerDayUtils.dateOnly(DateTime.now());
    final weekAgo = PrayerDayUtils.addDays(today, -6);

    return FutureBuilder(
      future: dao.getRecordsInRange(
        memberId,
        weekAgo,
        PrayerDayUtils.addDays(today, 1),
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const LinearProgressIndicator();
        }
        final records = snapshot.data!;
        final completed = records
            .where(
              (r) =>
                  r.status == PrayerStatus.prayed ||
                  r.status == PrayerStatus.prayedCongregation,
            )
            .length;
        final pct = ((completed / 35) * 100).clamp(0, 100).round();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Weekly completion: $pct%'),
            LinearProgressIndicator(value: pct / 100),
          ],
        );
      },
    );
  }
}
