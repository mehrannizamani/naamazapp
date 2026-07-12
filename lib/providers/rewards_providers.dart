import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/db/app_database.dart';
import 'dao_providers.dart';

final activeRewardsProvider = StreamProvider<List<Reward>>((ref) {
  return ref.watch(rewardsDaoProvider).watchActiveRewards();
});
