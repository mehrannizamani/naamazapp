// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_dao.dart';

// ignore_for_file: type=lint
mixin _$SettingsDaoMixin on DatabaseAccessor<AppDatabase> {
  $HouseholdSettingsTable get householdSettings =>
      attachedDatabase.householdSettings;
  SettingsDaoManager get managers => SettingsDaoManager(this);
}

class SettingsDaoManager {
  final _$SettingsDaoMixin _db;
  SettingsDaoManager(this._db);
  $$HouseholdSettingsTableTableManager get householdSettings =>
      $$HouseholdSettingsTableTableManager(
          _db.attachedDatabase, _db.householdSettings);
}
