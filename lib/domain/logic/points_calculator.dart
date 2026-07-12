import '../../core/constants/tuning_constants.dart';
import '../models/prayer_record_snapshot.dart';
import '../models/prayer_status.dart';

class PointsCalculator {
  PointsCalculator._();

  /// Full re-sum (not an incremental +=) each time it's called — this
  /// self-heals from edge cases like a user re-tapping a different status on
  /// an already-marked prayer, without needing careful increment/decrement
  /// bookkeeping. Cheap enough since it only runs on writes, not every
  /// frame, over a per-member record count in the low thousands per year.
  static int computeTotalPoints({
    required List<PrayerRecordSnapshot> records,
    required int qazaCompletedCount,
  }) {
    var total = 0;
    for (final r in records) {
      switch (r.status) {
        case PrayerStatus.prayed:
          total += TuningConstants.pointsPerPrayerOnTime;
          break;
        case PrayerStatus.prayedCongregation:
          total += TuningConstants.pointsPerPrayerCongregation;
          break;
        case PrayerStatus.qaza:
          total -= TuningConstants.pointsPenaltyPerQaza;
          break;
      }
    }
    total += qazaCompletedCount * TuningConstants.pointsPerQazaCompleted;
    return total;
  }
}
