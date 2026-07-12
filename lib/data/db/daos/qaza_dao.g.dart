// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'qaza_dao.dart';

// ignore_for_file: type=lint
mixin _$QazaDaoMixin on DatabaseAccessor<AppDatabase> {
  $MembersTable get members => attachedDatabase.members;
  $DailyPrayerRecordsTable get dailyPrayerRecords =>
      attachedDatabase.dailyPrayerRecords;
  $QazaCompletionEventsTable get qazaCompletionEvents =>
      attachedDatabase.qazaCompletionEvents;
  QazaDaoManager get managers => QazaDaoManager(this);
}

class QazaDaoManager {
  final _$QazaDaoMixin _db;
  QazaDaoManager(this._db);
  $$MembersTableTableManager get members =>
      $$MembersTableTableManager(_db.attachedDatabase, _db.members);
  $$DailyPrayerRecordsTableTableManager get dailyPrayerRecords =>
      $$DailyPrayerRecordsTableTableManager(
          _db.attachedDatabase, _db.dailyPrayerRecords);
  $$QazaCompletionEventsTableTableManager get qazaCompletionEvents =>
      $$QazaCompletionEventsTableTableManager(
          _db.attachedDatabase, _db.qazaCompletionEvents);
}
