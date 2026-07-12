import '../core/utils/date_utils.dart';
import '../data/db/daos/member_badges_dao.dart';
import '../data/db/daos/members_dao.dart';
import '../data/db/daos/prayer_records_dao.dart';
import '../data/db/daos/qaza_dao.dart';
import '../domain/logic/badge_evaluator.dart';
import '../domain/logic/points_calculator.dart';
import '../domain/logic/streak_calculator.dart';
import '../domain/models/prayer_record_snapshot.dart';
import '../domain/models/prayer_type.dart';

class StreakBadgeService {
  final MembersDao membersDao;
  final PrayerRecordsDao prayerRecordsDao;
  final QazaDao qazaDao;
  final MemberBadgesDao memberBadgesDao;

  StreakBadgeService({
    required this.membersDao,
    required this.prayerRecordsDao,
    required this.qazaDao,
    required this.memberBadgesDao,
  });

  /// Recomputes streak, total points, and newly-earned badges for
  /// [memberId], persisting the results. Call after any write to that
  /// member's prayer records or qaza completion events (both user taps and
  /// the qaza backfill trigger this).
  Future<void> recompute(String memberId, [DateTime? asOfDay]) async {
    final today = asOfDay ?? DateTime.now();
    final windowStart =
        PrayerDayUtils.addDays(PrayerDayUtils.dateOnly(today), -400);
    final windowEnd = PrayerDayUtils.addDays(PrayerDayUtils.dateOnly(today), 1);

    final records = await prayerRecordsDao.getRecordsInRange(
      memberId,
      windowStart,
      windowEnd,
    );
    final snapshots = records
        .map((r) => PrayerRecordSnapshot(
              prayerDate: r.prayerDate,
              prayerType: r.prayerType,
              status: r.status,
            ))
        .toList();

    final streak = StreakCalculator.computeCurrentStreak(snapshots, today);

    var qazaCompletedCount = 0;
    for (final type in kAllPrayerTypes) {
      qazaCompletedCount += await qazaDao.countCompletions(memberId, type);
    }

    final points = PointsCalculator.computeTotalPoints(
      records: snapshots,
      qazaCompletedCount: qazaCompletedCount,
    );

    await membersDao.setTotalPoints(memberId, points);

    final earnedKeys = await memberBadgesDao.getEarnedBadgeKeys(memberId);
    final newBadges = BadgeEvaluator.evaluateNewBadges(
      streak: streak,
      points: points,
      alreadyEarnedKeys: earnedKeys,
    );
    for (final key in newBadges) {
      await memberBadgesDao.awardBadge(memberId, key);
    }
  }
}
