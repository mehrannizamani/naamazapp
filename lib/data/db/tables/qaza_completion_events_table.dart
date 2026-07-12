import 'package:drift/drift.dart';

import '../../../domain/models/prayer_type.dart';
import 'daily_prayer_records_table.dart';
import 'members_table.dart';

/// Logs a "made up a missed prayer" event, distinct from the original
/// DailyPrayerRecords row (which stays `qaza` forever for accurate
/// historical reporting). A member's outstanding qaza count for a prayer
/// type is derived as
/// count(DailyPrayerRecords status=qaza) - count(QazaCompletionEvents),
/// not stored as a denormalized counter, so it can never drift out of sync
/// with its source rows.
class QazaCompletionEvents extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get memberId => text().references(Members, #id)();
  TextColumn get prayerType => textEnum<PrayerType>()();
  DateTimeColumn get completedAt => dateTime().withDefault(currentDateAndTime)();

  /// Reserved for a future UI that lets a user pick which specific missed
  /// day they're clearing; V1's Qaza Manager clears oldest-first implicitly
  /// via the derived-count formula, so this is unused but kept nullable.
  IntColumn get sourceDailyRecordId =>
      integer().nullable().references(DailyPrayerRecords, #id)();
}
