// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rewards_dao.dart';

// ignore_for_file: type=lint
mixin _$RewardsDaoMixin on DatabaseAccessor<AppDatabase> {
  $MembersTable get members => attachedDatabase.members;
  $RewardsTable get rewards => attachedDatabase.rewards;
  RewardsDaoManager get managers => RewardsDaoManager(this);
}

class RewardsDaoManager {
  final _$RewardsDaoMixin _db;
  RewardsDaoManager(this._db);
  $$MembersTableTableManager get members =>
      $$MembersTableTableManager(_db.attachedDatabase, _db.members);
  $$RewardsTableTableManager get rewards =>
      $$RewardsTableTableManager(_db.attachedDatabase, _db.rewards);
}
