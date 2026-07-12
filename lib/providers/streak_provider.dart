import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/utils/date_utils.dart';
import '../domain/logic/streak_calculator.dart';
import '../domain/models/prayer_record_snapshot.dart';
import 'dao_providers.dart';

/// Streak is derived live from prayer records, not stored — this keeps it
/// always consistent with the underlying records without needing a
/// separate cache-invalidation path.
final memberStreakProvider =
    FutureProvider.family<int, String>((ref, memberId) async {
  final dao = ref.watch(prayerRecordsDaoProvider);
  final today = PrayerDayUtils.dateOnly(DateTime.now());
  final from = PrayerDayUtils.addDays(today, -400);
  final records = await dao.getRecordsInRange(
    memberId,
    from,
    PrayerDayUtils.addDays(today, 1),
  );
  final snapshots = records
      .map((r) => PrayerRecordSnapshot(
            prayerDate: r.prayerDate,
            prayerType: r.prayerType,
            status: r.status,
          ))
      .toList();
  return StreakCalculator.computeCurrentStreak(snapshots, today);
});
