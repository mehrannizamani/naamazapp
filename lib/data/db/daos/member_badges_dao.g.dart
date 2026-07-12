// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_badges_dao.dart';

// ignore_for_file: type=lint
mixin _$MemberBadgesDaoMixin on DatabaseAccessor<AppDatabase> {
  $MembersTable get members => attachedDatabase.members;
  $MemberBadgesTable get memberBadges => attachedDatabase.memberBadges;
  MemberBadgesDaoManager get managers => MemberBadgesDaoManager(this);
}

class MemberBadgesDaoManager {
  final _$MemberBadgesDaoMixin _db;
  MemberBadgesDaoManager(this._db);
  $$MembersTableTableManager get members =>
      $$MembersTableTableManager(_db.attachedDatabase, _db.members);
  $$MemberBadgesTableTableManager get memberBadges =>
      $$MemberBadgesTableTableManager(_db.attachedDatabase, _db.memberBadges);
}
