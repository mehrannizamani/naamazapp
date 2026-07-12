import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/city_repository.dart';
import '../services/app_bootstrap_service.dart';
import '../services/qaza_backfill_service.dart';
import '../services/streak_badge_service.dart';
import 'dao_providers.dart';
import 'db_provider.dart';

final cityRepositoryProvider =
    Provider<CityRepository>((ref) => CityRepository());

final streakBadgeServiceProvider = Provider<StreakBadgeService>((ref) {
  return StreakBadgeService(
    membersDao: ref.watch(membersDaoProvider),
    prayerRecordsDao: ref.watch(prayerRecordsDaoProvider),
    qazaDao: ref.watch(qazaDaoProvider),
    memberBadgesDao: ref.watch(memberBadgesDaoProvider),
  );
});

final qazaBackfillServiceProvider = Provider<QazaBackfillService>((ref) {
  return QazaBackfillService(
    db: ref.watch(appDatabaseProvider),
    membersDao: ref.watch(membersDaoProvider),
    prayerRecordsDao: ref.watch(prayerRecordsDaoProvider),
    settingsDao: ref.watch(settingsDaoProvider),
    streakBadgeService: ref.watch(streakBadgeServiceProvider),
  );
});

final appBootstrapServiceProvider = Provider<AppBootstrapService>((ref) {
  return AppBootstrapService(
    db: ref.watch(appDatabaseProvider),
    settingsDao: ref.watch(settingsDaoProvider),
    qazaBackfillService: ref.watch(qazaBackfillServiceProvider),
    cityRepository: ref.watch(cityRepositoryProvider),
  );
});

/// Runs once at app start; the UI gates on this before showing any screen.
final bootstrapFutureProvider = FutureProvider<void>((ref) {
  return ref.watch(appBootstrapServiceProvider).bootstrap();
});
