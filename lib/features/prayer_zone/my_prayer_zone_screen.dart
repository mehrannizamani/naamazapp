import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/prayer_status.dart';
import '../../domain/models/prayer_type.dart';
import '../../providers/badges_providers.dart';
import '../../providers/dao_providers.dart';
import '../../providers/members_providers.dart';
import '../../providers/prayer_records_providers.dart';
import '../../providers/prayer_time_providers.dart';
import '../../providers/service_providers.dart';
import '../../providers/session_provider.dart';
import '../../providers/streak_provider.dart';
import '../../services/prayer_time_service.dart';
import '../family_portal/family_portal_screen.dart';
import '../qaza_manager/qaza_manager_screen.dart';
import 'widgets/prayer_action_card.dart';
import 'widgets/status_bar.dart';

DateTime _timeFor(DailyPrayerTimes times, PrayerType type) {
  switch (type) {
    case PrayerType.fajr:
      return times.fajr;
    case PrayerType.dhuhr:
      return times.dhuhr;
    case PrayerType.asr:
      return times.asr;
    case PrayerType.maghrib:
      return times.maghrib;
    case PrayerType.isha:
      return times.isha;
  }
}

class MyPrayerZoneScreen extends ConsumerWidget {
  const MyPrayerZoneScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final memberId = ref.watch(activeMemberIdProvider);
    if (memberId == null) {
      return const Scaffold(body: Center(child: Text('No active session.')));
    }

    final memberAsync = ref.watch(memberByIdProvider(memberId));
    final recordsAsync = ref.watch(todayRecordsProvider(memberId));
    final badgesAsync = ref.watch(memberBadgesProvider(memberId));
    final streakAsync = ref.watch(memberStreakProvider(memberId));
    final prayerTimes = ref.watch(todayPrayerTimesProvider);

    void logout() {
      ref.read(activeMemberIdProvider.notifier).state = null;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const FamilyPortalScreen()),
        (route) => false,
      );
    }

    Future<void> markPrayer(PrayerType type, PrayerStatus status) async {
      final today = DateTime.now();
      await ref.read(prayerRecordsDaoProvider).upsertRecord(
            memberId: memberId,
            date: DateTime.utc(today.year, today.month, today.day),
            prayerType: type,
            status: status,
          );
      await ref.read(streakBadgeServiceProvider).recompute(memberId);
      ref.invalidate(todayRecordsProvider(memberId));
      ref.invalidate(memberByIdProvider(memberId));
      ref.invalidate(memberBadgesProvider(memberId));
      ref.invalidate(memberStreakProvider(memberId));
    }

    return Scaffold(
      appBar: AppBar(
        title: memberAsync.when(
          data: (m) => Text(m?.name ?? 'My Prayer Zone'),
          loading: () => const Text('My Prayer Zone'),
          error: (e, st) => const Text('My Prayer Zone'),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.list_alt),
            tooltip: 'Qaza Manager',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const QazaManagerScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: logout,
          ),
        ],
      ),
      body: Column(
        children: [
          memberAsync.when(
            data: (member) => StatusBar(
              streak: streakAsync.maybeWhen(
                data: (s) => s,
                orElse: () => 0,
              ),
              points: member?.totalPoints ?? 0,
              badgeCount: badgesAsync.maybeWhen(
                data: (b) => b.length,
                orElse: () => 0,
              ),
            ),
            loading: () => const LinearProgressIndicator(),
            error: (e, st) => const SizedBox.shrink(),
          ),
          Expanded(
            child: recordsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, st) => Center(child: Text('Error: $e')),
              data: (records) {
                final statusByType = <PrayerType, PrayerStatus>{
                  for (final r in records) r.prayerType: r.status,
                };
                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: kAllPrayerTypes.map((type) {
                    final time =
                        prayerTimes == null ? null : _timeFor(prayerTimes, type);
                    final arrived =
                        time == null || !DateTime.now().isBefore(time);
                    return PrayerActionCard(
                      prayerType: type,
                      time: time,
                      currentStatus: statusByType[type],
                      enabled: arrived,
                      onMark: (status) => markPrayer(type, status),
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
