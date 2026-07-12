import '../core/constants/tuning_constants.dart';
import '../core/utils/date_utils.dart';
import '../data/db/app_database.dart';
import '../data/db/daos/members_dao.dart';
import '../data/db/daos/prayer_records_dao.dart';
import '../data/db/daos/settings_dao.dart';
import '../domain/logic/qaza_detector.dart';
import '../domain/models/prayer_record_snapshot.dart';
import '../domain/models/prayer_status.dart';
import 'streak_badge_service.dart';

/// Implements the automatic qaza detection algorithm: on every app launch,
/// catches up on any past days that were missed (device wasn't opened),
/// using HouseholdSettings.lastProcessedDate as a watermark. No
/// WorkManager/background service is used — this "catch up on next launch"
/// pattern is the correct fit given the shared device may not run the app
/// in the background reliably.
class QazaBackfillService {
  final AppDatabase db;
  final MembersDao membersDao;
  final PrayerRecordsDao prayerRecordsDao;
  final SettingsDao settingsDao;
  final StreakBadgeService streakBadgeService;

  QazaBackfillService({
    required this.db,
    required this.membersDao,
    required this.prayerRecordsDao,
    required this.settingsDao,
    required this.streakBadgeService,
  });

  Future<void> runBackfill(double utcOffsetHours) async {
    final settings = await settingsDao.getSettings();
    if (settings == null) return; // first-run setup hasn't happened yet

    final today = PrayerDayUtils.currentPrayerDay(utcOffsetHours);
    final storedLastProcessed = settings.lastProcessedDate;

    if (storedLastProcessed == null) {
      // First launch ever: nothing to backfill, just start the watermark.
      await settingsDao.updateLastProcessedDate(today);
      return;
    }

    var cursor = PrayerDayUtils.dateOnly(storedLastProcessed);
    if (!cursor.isBefore(today)) return; // already processed this day

    final members = await membersDao.watchActiveMembers().first;
    var daysProcessed = 0;

    while (cursor.isBefore(today) &&
        daysProcessed < TuningConstants.maxBackfillDays) {
      final dayStart = cursor;
      final dayEnd = PrayerDayUtils.addDays(cursor, 1);

      await db.transaction(() async {
        for (final member in members) {
          final existing = await prayerRecordsDao.getRecordsInRange(
            member.id,
            dayStart,
            dayEnd,
          );
          final existingSnapshots = existing
              .map((r) => PrayerRecordSnapshot(
                    prayerDate: r.prayerDate,
                    prayerType: r.prayerType,
                    status: r.status,
                  ))
              .toList();

          final missing = QazaDetector.detectMissing(
            existingRecords: existingSnapshots,
            fromInclusive: dayStart,
            toExclusive: dayEnd,
          );

          for (final m in missing) {
            await prayerRecordsDao.insertIfAbsent(
              memberId: member.id,
              date: m.date,
              prayerType: m.prayerType,
              status: PrayerStatus.qaza,
              autoRecorded: true,
            );
          }

          await streakBadgeService.recompute(member.id, dayEnd);
        }
        await settingsDao.updateLastProcessedDate(dayEnd);
      });

      cursor = dayEnd;
      daysProcessed++;
    }

    if (cursor.isBefore(today)) {
      // maxBackfillDays cap reached on an extreme gap: skip ahead to today
      // without fabricating qaza for the remaining, very old days — a
      // documented trade-off to bound startup latency.
      await settingsDao.updateLastProcessedDate(today);
    }
  }
}
