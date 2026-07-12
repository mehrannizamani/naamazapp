import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/prayer_status.dart';
import '../domain/models/prayer_type.dart';
import 'dao_providers.dart';

/// Per-prayer-type outstanding qaza count for a member, derived as
/// count(status=qaza) - count(completion events) — see
/// QazaCompletionEvents table docs for why this isn't a stored counter.
final qazaCountsProvider =
    FutureProvider.family<Map<PrayerType, int>, String>((ref, memberId) async {
  final prayerRecordsDao = ref.watch(prayerRecordsDaoProvider);
  final qazaDao = ref.watch(qazaDaoProvider);

  final farPast = DateTime.utc(2000);
  final farFuture = DateTime.utc(2100);
  final allRecords =
      await prayerRecordsDao.getRecordsInRange(memberId, farPast, farFuture);

  final counts = <PrayerType, int>{};
  for (final type in kAllPrayerTypes) {
    final qazaCount = allRecords
        .where((r) => r.prayerType == type && r.status == PrayerStatus.qaza)
        .length;
    final completedCount = await qazaDao.countCompletions(memberId, type);
    final outstanding = qazaCount - completedCount;
    counts[type] = outstanding < 0 ? 0 : outstanding;
  }
  return counts;
});
