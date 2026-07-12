import 'package:family_prayer_tracker/domain/logic/streak_calculator.dart';
import 'package:family_prayer_tracker/domain/models/prayer_record_snapshot.dart';
import 'package:family_prayer_tracker/domain/models/prayer_status.dart';
import 'package:family_prayer_tracker/domain/models/prayer_type.dart';
import 'package:flutter_test/flutter_test.dart';

List<PrayerRecordSnapshot> _fullDay(
  DateTime date, {
  PrayerStatus status = PrayerStatus.prayed,
}) {
  return PrayerType.values
      .map(
        (t) => PrayerRecordSnapshot(
          prayerDate: date,
          prayerType: t,
          status: status,
        ),
      )
      .toList();
}

void main() {
  group('StreakCalculator', () {
    test('empty history has streak 0', () {
      final streak =
          StreakCalculator.computeCurrentStreak([], DateTime.utc(2026, 7, 11));
      expect(streak, 0);
    });

    test('consecutive complete days count toward streak', () {
      final today = DateTime.utc(2026, 7, 11);
      final records = <PrayerRecordSnapshot>[
        ..._fullDay(DateTime.utc(2026, 7, 9)),
        ..._fullDay(DateTime.utc(2026, 7, 10)),
        ..._fullDay(today),
      ];
      final streak = StreakCalculator.computeCurrentStreak(records, today);
      expect(streak, 3);
    });

    test('a qaza on a day breaks the streak', () {
      final today = DateTime.utc(2026, 7, 11);
      final records = <PrayerRecordSnapshot>[
        ..._fullDay(DateTime.utc(2026, 7, 8)),
        ..._fullDay(DateTime.utc(2026, 7, 9), status: PrayerStatus.qaza),
        ..._fullDay(DateTime.utc(2026, 7, 10)),
        ..._fullDay(today),
      ];
      final streak = StreakCalculator.computeCurrentStreak(records, today);
      expect(streak, 2);
    });

    test('congregation counts same as prayed toward streak', () {
      final today = DateTime.utc(2026, 7, 11);
      final records = _fullDay(today, status: PrayerStatus.prayedCongregation);
      final streak = StreakCalculator.computeCurrentStreak(records, today);
      expect(streak, 1);
    });

    test('in-progress today with fewer than 5 marked does not count yet', () {
      final today = DateTime.utc(2026, 7, 11);
      final records = <PrayerRecordSnapshot>[
        ..._fullDay(DateTime.utc(2026, 7, 10)),
        PrayerRecordSnapshot(
          prayerDate: today,
          prayerType: PrayerType.fajr,
          status: PrayerStatus.prayed,
        ),
      ];
      final streak = StreakCalculator.computeCurrentStreak(records, today);
      expect(streak, 1);
    });
  });
}
