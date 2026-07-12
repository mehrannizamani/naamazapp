import 'package:drift/drift.dart';

import 'members_table.dart';

class MemberBadges extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get memberId => text().references(Members, #id)();
  TextColumn get badgeKey => text()();
  DateTimeColumn get earnedAt => dateTime().withDefault(currentDateAndTime)();

  /// A badge is earned once and never revoked, even if a streak later
  /// breaks — positive reinforcement, not punitive.
  @override
  List<Set<Column>> get uniqueKeys => [
        {memberId, badgeKey},
      ];
}
