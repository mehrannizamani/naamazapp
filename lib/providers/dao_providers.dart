import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/db/daos/member_badges_dao.dart';
import '../data/db/daos/members_dao.dart';
import '../data/db/daos/prayer_records_dao.dart';
import '../data/db/daos/qaza_dao.dart';
import '../data/db/daos/rewards_dao.dart';
import '../data/db/daos/settings_dao.dart';
import 'db_provider.dart';

final membersDaoProvider = Provider<MembersDao>(
  (ref) => MembersDao(ref.watch(appDatabaseProvider)),
);

final prayerRecordsDaoProvider = Provider<PrayerRecordsDao>(
  (ref) => PrayerRecordsDao(ref.watch(appDatabaseProvider)),
);

final qazaDaoProvider = Provider<QazaDao>(
  (ref) => QazaDao(ref.watch(appDatabaseProvider)),
);

final rewardsDaoProvider = Provider<RewardsDao>(
  (ref) => RewardsDao(ref.watch(appDatabaseProvider)),
);

final settingsDaoProvider = Provider<SettingsDao>(
  (ref) => SettingsDao(ref.watch(appDatabaseProvider)),
);

final memberBadgesDaoProvider = Provider<MemberBadgesDao>(
  (ref) => MemberBadgesDao(ref.watch(appDatabaseProvider)),
);
