import 'package:drift/drift.dart';

import '../../../domain/models/prayer_status.dart';
import '../../../domain/models/prayer_type.dart';
import 'members_table.dart';

class DailyPrayerRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get memberId => text().references(Members, #id)();

  /// Date-only, normalized to the household timezone's midnight (see
  /// PrayerDayUtils.dateOnly). Never a "today, not yet marked" placeholder
  /// row — absence of a row is what "not yet recorded" means.
  DateTimeColumn get prayerDate => dateTime()();
  TextColumn get prayerType => textEnum<PrayerType>()();
  TextColumn get status => textEnum<PrayerStatus>()();
  DateTimeColumn get recordedAt => dateTime().withDefault(currentDateAndTime)();

  /// True if this row was written by the automatic qaza backfill rather
  /// than a user tapping an action button.
  BoolColumn get autoRecorded => boolean().withDefault(const Constant(false))();

  @override
  List<Set<Column>> get uniqueKeys => [
        {memberId, prayerDate, prayerType},
      ];
}
