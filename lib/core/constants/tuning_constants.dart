import '../../domain/models/badge.dart';

/// All streak/points/badge magic numbers live here so they're adjustable in
/// one place without touching calculation logic. These are sensible V1
/// defaults, not values fixed by the product spec.
class TuningConstants {
  TuningConstants._();

  static const int pointsPerPrayerOnTime = 10;
  static const int pointsPerPrayerCongregation = 15;
  static const int pointsPerQazaCompleted = 3;

  /// No negative points for a missed prayer by default — avoids
  /// demoralizing kids; a household can tune this up later if desired.
  static const int pointsPenaltyPerQaza = 0;

  static const int prayersRequiredPerDayForStreak = 5;

  /// "Prayed in Congregation" keeps a streak alive just like "Prayed" does;
  /// congregation only earns bonus points, not extra streak credit.
  static const bool congregationCountsSameAsPrayedForStreak = true;

  /// Caps how many past days the qaza backfill will process in one pass, to
  /// bound startup latency after a very long gap (e.g. app unused for a
  /// year) on a low-end shared household device.
  static const int maxBackfillDays = 60;

  static const List<BadgeDefinition> badgeDefinitions = [
    BadgeDefinition(
      key: 'starter_3',
      name: '3-Day Streak',
      kind: BadgeKind.streak,
      threshold: 3,
    ),
    BadgeDefinition(
      key: 'consistent_7',
      name: 'Consistent Week',
      kind: BadgeKind.streak,
      threshold: 7,
    ),
    BadgeDefinition(
      key: 'dedicated_30',
      name: 'Dedicated Month',
      kind: BadgeKind.streak,
      threshold: 30,
    ),
    BadgeDefinition(
      key: 'points_100',
      name: 'Century Club',
      kind: BadgeKind.points,
      threshold: 100,
    ),
    BadgeDefinition(
      key: 'points_500',
      name: 'High Achiever',
      kind: BadgeKind.points,
      threshold: 500,
    ),
  ];
}
