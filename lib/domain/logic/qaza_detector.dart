import '../../core/utils/date_utils.dart';
import '../models/prayer_record_snapshot.dart';
import '../models/prayer_type.dart';

class QazaDetectionResult {
  final DateTime date;
  final PrayerType prayerType;

  const QazaDetectionResult(this.date, this.prayerType);
}

class QazaDetector {
  QazaDetector._();

  /// Given [existingRecords] for a single member covering the half-open
  /// range [fromInclusive, toExclusive), returns the (date, prayerType)
  /// pairs that have no record and should be auto-recorded as qaza.
  /// [toExclusive] ("today") is never included — a day is only backfilled
  /// once it has fully ended, i.e. once the next calendar day has begun.
  /// Pure and idempotent: calling this again over an already-fully-recorded
  /// range returns an empty list.
  static List<QazaDetectionResult> detectMissing({
    required List<PrayerRecordSnapshot> existingRecords,
    required DateTime fromInclusive,
    required DateTime toExclusive,
  }) {
    final recorded = <String>{};
    for (final r in existingRecords) {
      final d = PrayerDayUtils.dateOnly(r.prayerDate);
      recorded.add('${d.toIso8601String()}_${r.prayerType.name}');
    }

    final results = <QazaDetectionResult>[];
    var cursor = PrayerDayUtils.dateOnly(fromInclusive);
    final end = PrayerDayUtils.dateOnly(toExclusive);
    while (cursor.isBefore(end)) {
      for (final type in kAllPrayerTypes) {
        final key = '${cursor.toIso8601String()}_${type.name}';
        if (!recorded.contains(key)) {
          results.add(QazaDetectionResult(cursor, type));
        }
      }
      cursor = PrayerDayUtils.addDays(cursor, 1);
    }
    return results;
  }
}
