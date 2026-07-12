import '../../core/constants/tuning_constants.dart';
import '../../core/utils/date_utils.dart';
import '../models/prayer_record_snapshot.dart';
import '../models/prayer_status.dart';
import '../models/prayer_type.dart';

class StreakCalculator {
  StreakCalculator._();

  /// Computes the current streak (consecutive complete prayer-days) as of
  /// [asOfDay]. A day counts if all 5 prayer types have status `prayed` or
  /// `prayedCongregation`; any `qaza` (or a missing prayer, which the qaza
  /// backfill always converts to `qaza` for past days) breaks the streak.
  /// `asOfDay` itself only joins the streak once fully complete — before
  /// that, the streak reflects "as of yesterday" so a still-in-progress day
  /// can't be counted before it's actually finished.
  static int computeCurrentStreak(
    List<PrayerRecordSnapshot> records,
    DateTime asOfDay,
  ) {
    final today = PrayerDayUtils.dateOnly(asOfDay);
    final byDate = <DateTime, Map<PrayerType, PrayerStatus>>{};
    for (final r in records) {
      final d = PrayerDayUtils.dateOnly(r.prayerDate);
      byDate.putIfAbsent(d, () => {})[r.prayerType] = r.status;
    }

    bool isDayComplete(DateTime day) {
      final dayRecords = byDate[day];
      if (dayRecords == null) return false;
      if (dayRecords.length < TuningConstants.prayersRequiredPerDayForStreak) {
        return false;
      }
      return dayRecords.values.every(
        (status) =>
            status == PrayerStatus.prayed ||
            (TuningConstants.congregationCountsSameAsPrayedForStreak &&
                status == PrayerStatus.prayedCongregation),
      );
    }

    var cursor = today;
    if (!isDayComplete(cursor)) {
      cursor = PrayerDayUtils.addDays(cursor, -1);
    }

    var streak = 0;
    while (isDayComplete(cursor)) {
      streak++;
      cursor = PrayerDayUtils.addDays(cursor, -1);
    }
    return streak;
  }
}
