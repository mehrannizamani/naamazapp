import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/member_badges_table.dart';

part 'member_badges_dao.g.dart';

@DriftAccessor(tables: [MemberBadges])
class MemberBadgesDao extends DatabaseAccessor<AppDatabase>
    with _$MemberBadgesDaoMixin {
  MemberBadgesDao(super.db);

  Stream<List<MemberBadge>> watchBadges(String memberId) {
    return (select(memberBadges)..where((b) => b.memberId.equals(memberId)))
        .watch();
  }

  Future<Set<String>> getEarnedBadgeKeys(String memberId) async {
    final rows = await (select(memberBadges)
          ..where((b) => b.memberId.equals(memberId)))
        .get();
    return rows.map((r) => r.badgeKey).toSet();
  }

  Future<void> awardBadge(String memberId, String badgeKey) {
    return into(memberBadges).insert(
      MemberBadgesCompanion.insert(memberId: memberId, badgeKey: badgeKey),
      mode: InsertMode.insertOrIgnore,
    );
  }
}
