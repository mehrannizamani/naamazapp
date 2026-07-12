import 'package:family_prayer_tracker/domain/logic/qaza_detector.dart';
import 'package:family_prayer_tracker/domain/models/prayer_record_snapshot.dart';
import 'package:family_prayer_tracker/domain/models/prayer_status.dart';
import 'package:family_prayer_tracker/domain/models/prayer_type.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('QazaDetector', () {
    test('single missed day with no records produces 5 qaza entries', () {
      final day = DateTime.utc(2026, 7, 10);
      final results = QazaDetector.detectMissing(
        existingRecords: [],
        fromInclusive: day,
        toExclusive: DateTime.utc(2026, 7, 11),
      );
      expect(results.length, 5);
    });

    test('multi-day gap produces correct rows per date, none for "today"', () {
      final results = QazaDetector.detectMissing(
        existingRecords: [],
        fromInclusive: DateTime.utc(2026, 7, 6),
        toExclusive: DateTime.utc(2026, 7, 11),
      );
      expect(results.length, 5 * 5);
      expect(
        results.any((r) => r.date == DateTime.utc(2026, 7, 11)),
        isFalse,
      );
    });

    test('partially-marked day only backfills the blank prayers', () {
      final day = DateTime.utc(2026, 7, 10);
      final existing = [
        PrayerRecordSnapshot(
          prayerDate: day,
          prayerType: PrayerType.fajr,
          status: PrayerStatus.prayed,
        ),
        PrayerRecordSnapshot(
          prayerDate: day,
          prayerType: PrayerType.dhuhr,
          status: PrayerStatus.qaza,
        ),
      ];
      final results = QazaDetector.detectMissing(
        existingRecords: existing,
        fromInclusive: day,
        toExclusive: DateTime.utc(2026, 7, 11),
      );
      expect(results.length, 3);
      expect(results.any((r) => r.prayerType == PrayerType.fajr), isFalse);
      expect(results.any((r) => r.prayerType == PrayerType.dhuhr), isFalse);
    });

    test('an already-fully-recorded range is a no-op (idempotent)', () {
      final day = DateTime.utc(2026, 7, 10);
      final existing = PrayerType.values
          .map(
            (t) => PrayerRecordSnapshot(
              prayerDate: day,
              prayerType: t,
              status: PrayerStatus.prayed,
            ),
          )
          .toList();
      final results = QazaDetector.detectMissing(
        existingRecords: existing,
        fromInclusive: day,
        toExclusive: DateTime.utc(2026, 7, 11),
      );
      expect(results, isEmpty);
    });

    test('empty range (from == to) produces no results', () {
      final day = DateTime.utc(2026, 7, 10);
      final results = QazaDetector.detectMissing(
        existingRecords: [],
        fromInclusive: day,
        toExclusive: day,
      );
      expect(results, isEmpty);
    });
  });
}
