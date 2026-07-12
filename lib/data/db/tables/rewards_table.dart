import 'package:drift/drift.dart';

import 'members_table.dart';

class Rewards extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 60)();
  TextColumn get description => text().withDefault(const Constant(''))();
  IntColumn get pointsThreshold => integer()();
  TextColumn get createdByMemberId =>
      text().nullable().references(Members, #id)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}
