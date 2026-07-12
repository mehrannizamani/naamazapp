import 'package:drift/drift.dart';

import '../../../domain/models/prayer_status.dart';
import '../../../domain/models/prayer_type.dart';
import '../app_database.dart';
import '../tables/daily_prayer_records_table.dart';

part 'prayer_records_dao.g.dart';

@DriftAccessor(tables: [DailyPrayerRecords])
class PrayerRecordsDao extends DatabaseAccessor<AppDatabase>
    with _$PrayerRecordsDaoMixin {
  PrayerRecordsDao(super.db);

  Stream<List<DailyPrayerRecord>> watchRecordsForDate(
    String memberId,
    DateTime date,
  ) {
    return (select(dailyPrayerRecords)
          ..where(
            (r) => r.memberId.equals(memberId) & r.prayerDate.equals(date),
          ))
        .watch();
  }

  /// [fromInclusive, toExclusive) date range.
  Future<List<DailyPrayerRecord>> getRecordsInRange(
    String memberId,
    DateTime fromInclusive,
    DateTime toExclusive,
  ) {
    return (select(dailyPrayerRecords)
          ..where(
            (r) =>
                r.memberId.equals(memberId) &
                r.prayerDate.isBiggerOrEqualValue(fromInclusive) &
                r.prayerDate.isSmallerThanValue(toExclusive),
          ))
        .get();
  }

  /// Upserts today's status when a user taps an action button — overwrites
  /// any prior status for that (member, date, prayerType), which is the
  /// correct behavior for a user correcting a mis-tap.
  Future<void> upsertRecord({
    required String memberId,
    required DateTime date,
    required PrayerType prayerType,
    required PrayerStatus status,
    bool autoRecorded = false,
  }) {
    return into(dailyPrayerRecords).insertOnConflictUpdate(
      DailyPrayerRecordsCompanion.insert(
        memberId: memberId,
        prayerDate: date,
        prayerType: prayerType,
        status: status,
        autoRecorded: Value(autoRecorded),
        recordedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Used by the qaza backfill: only inserts if no row exists yet for this
  /// (member, date, prayerType) — idempotent via insertOrIgnore plus the
  /// table's unique constraint, so re-running backfill for an
  /// already-processed range is a safe no-op.
  Future<void> insertIfAbsent({
    required String memberId,
    required DateTime date,
    required PrayerType prayerType,
    required PrayerStatus status,
    bool autoRecorded = false,
  }) {
    return into(dailyPrayerRecords).insert(
      DailyPrayerRecordsCompanion.insert(
        memberId: memberId,
        prayerDate: date,
        prayerType: prayerType,
        status: status,
        autoRecorded: Value(autoRecorded),
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }
}
