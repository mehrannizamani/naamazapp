import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/members_table.dart';

part 'members_dao.g.dart';

@DriftAccessor(tables: [Members])
class MembersDao extends DatabaseAccessor<AppDatabase> with _$MembersDaoMixin {
  MembersDao(super.db);

  Stream<List<Member>> watchActiveMembers() {
    return (select(members)..where((m) => m.isArchived.equals(false))).watch();
  }

  Future<Member?> getById(String id) {
    return (select(members)..where((m) => m.id.equals(id))).getSingleOrNull();
  }

  Future<void> insertMember(MembersCompanion member) {
    return into(members).insert(member);
  }

  Future<void> updateMember(MembersCompanion member) {
    return update(members).replace(member);
  }

  Future<void> archiveMember(String id) {
    return (update(members)..where((m) => m.id.equals(id)))
        .write(const MembersCompanion(isArchived: Value(true)));
  }

  Future<void> setTotalPoints(String id, int points) {
    return (update(members)..where((m) => m.id.equals(id)))
        .write(MembersCompanion(totalPoints: Value(points)));
  }
}
