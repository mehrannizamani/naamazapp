// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prayer_records_dao.dart';

// ignore_for_file: type=lint
mixin _$PrayerRecordsDaoMixin on DatabaseAccessor<AppDatabase> {
  $MembersTable get members => attachedDatabase.members;
  $DailyPrayerRecordsTable get dailyPrayerRecords =>
      attachedDatabase.dailyPrayerRecords;
  PrayerRecordsDaoManager get managers => PrayerRecordsDaoManager(this);
}

class PrayerRecordsDaoManager {
  final _$PrayerRecordsDaoMixin _db;
  PrayerRecordsDaoManager(this._db);
  $$MembersTableTableManager get members =>
      $$MembersTableTableManager(_db.attachedDatabase, _db.members);
  $$DailyPrayerRecordsTableTableManager get dailyPrayerRecords =>
      $$DailyPrayerRecordsTableTableManager(
          _db.attachedDatabase, _db.dailyPrayerRecords);
}
