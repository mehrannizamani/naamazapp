import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/household_settings_table.dart';

part 'settings_dao.g.dart';

@DriftAccessor(tables: [HouseholdSettings])
class SettingsDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(super.db);

  Stream<HouseholdSetting?> watchSettings() {
    return (select(householdSettings)..where((s) => s.id.equals(0)))
        .watchSingleOrNull();
  }

  Future<HouseholdSetting?> getSettings() {
    return (select(householdSettings)..where((s) => s.id.equals(0)))
        .getSingleOrNull();
  }

  Future<void> upsertSettings(HouseholdSettingsCompanion settings) {
    return into(householdSettings)
        .insertOnConflictUpdate(settings.copyWith(id: const Value(0)));
  }

  Future<void> updateLastProcessedDate(DateTime date) {
    return (update(householdSettings)..where((s) => s.id.equals(0)))
        .write(HouseholdSettingsCompanion(lastProcessedDate: Value(date)));
  }
}
