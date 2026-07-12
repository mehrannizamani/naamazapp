import 'package:drift/drift.dart';

import '../../../domain/models/member_role.dart';

class Members extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 40)();
  IntColumn get avatarColor => integer()();
  TextColumn get avatarIcon => text()();
  TextColumn get pinHash => text()();
  TextColumn get pinSalt => text()();
  TextColumn get role => textEnum<MemberRole>()();

  /// Denormalized cache, recomputed by StreakBadgeService whenever this
  /// member's prayer records or qaza completions change — kept here so
  /// Family Portal / status bar reads are O(1) without re-aggregating
  /// history on every render.
  IntColumn get totalPoints => integer().withDefault(const Constant(0))();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  /// Soft-delete flag, preserves FK integrity for historical prayer records
  /// and reports even after a member is removed from the active roster.
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
