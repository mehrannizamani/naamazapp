import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/rewards_table.dart';

part 'rewards_dao.g.dart';

@DriftAccessor(tables: [Rewards])
class RewardsDao extends DatabaseAccessor<AppDatabase> with _$RewardsDaoMixin {
  RewardsDao(super.db);

  Stream<List<Reward>> watchActiveRewards() {
    return (select(rewards)..where((r) => r.isActive.equals(true))).watch();
  }

  Future<void> addReward(RewardsCompanion reward) {
    return into(rewards).insert(reward);
  }

  Future<void> updateReward(RewardsCompanion reward) {
    return update(rewards).replace(reward);
  }

  Future<void> deactivateReward(int id) {
    return (update(rewards)..where((r) => r.id.equals(id)))
        .write(const RewardsCompanion(isActive: Value(false)));
  }
}
