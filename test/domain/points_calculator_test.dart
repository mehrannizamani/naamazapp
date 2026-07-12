import 'package:family_prayer_tracker/core/constants/tuning_constants.dart';
import 'package:family_prayer_tracker/domain/logic/points_calculator.dart';
import 'package:family_prayer_tracker/domain/models/prayer_record_snapshot.dart';
import 'package:family_prayer_tracker/domain/models/prayer_status.dart';
import 'package:family_prayer_tracker/domain/models/prayer_type.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('re-sum matches hand-computed totals for a mixed record set', () {
    final day = DateTime.utc(2026, 7, 11);
    final records = [
      PrayerRecordSnapshot(
        prayerDate: day,
        prayerType: PrayerType.fajr,
        status: PrayerStatus.prayed,
      ),
      PrayerRecordSnapshot(
        prayerDate: day,
        prayerType: PrayerType.dhuhr,
        status: PrayerStatus.prayedCongregation,
      ),
      PrayerRecordSnapshot(
        prayerDate: day,
        prayerType: PrayerType.asr,
        status: PrayerStatus.qaza,
      ),
    ];

    final total = PointsCalculator.computeTotalPoints(
      records: records,
      qazaCompletedCount: 2,
    );

    const expected = TuningConstants.pointsPerPrayerOnTime +
        TuningConstants.pointsPerPrayerCongregation -
        TuningConstants.pointsPenaltyPerQaza +
        2 * TuningConstants.pointsPerQazaCompleted;

    expect(total, expected);
  });

  test('empty record set with no qaza completions is 0 points', () {
    final total = PointsCalculator.computeTotalPoints(
      records: const [],
      qazaCompletedCount: 0,
    );
    expect(total, 0);
  });
}
