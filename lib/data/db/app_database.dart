import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../domain/models/member_role.dart';
import '../../domain/models/prayer_status.dart';
import '../../domain/models/prayer_type.dart';
import 'daos/member_badges_dao.dart';
import 'daos/members_dao.dart';
import 'daos/prayer_records_dao.dart';
import 'daos/qaza_dao.dart';
import 'daos/rewards_dao.dart';
import 'daos/settings_dao.dart';
import 'tables/daily_prayer_records_table.dart';
import 'tables/household_settings_table.dart';
import 'tables/member_badges_table.dart';
import 'tables/members_table.dart';
import 'tables/qaza_completion_events_table.dart';
import 'tables/rewards_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Members,
    MemberBadges,
    DailyPrayerRecords,
    QazaCompletionEvents,
    Rewards,
    HouseholdSettings,
  ],
  daos: [
    MembersDao,
    PrayerRecordsDao,
    QazaDao,
    RewardsDao,
    SettingsDao,
    MemberBadgesDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
      );

  static QueryExecutor _openConnection() {
    return LazyDatabase(() async {
      final dir = await getApplicationDocumentsDirectory();
      final file = File(p.join(dir.path, 'family_prayer_tracker.sqlite'));
      return NativeDatabase.createInBackground(file);
    });
  }
}
