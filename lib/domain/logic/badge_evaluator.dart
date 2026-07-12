import '../../core/constants/tuning_constants.dart';
import '../models/badge.dart';

class BadgeEvaluator {
  BadgeEvaluator._();

  /// Returns the badge keys newly earned given the current [streak] and
  /// [points], excluding anything already in [alreadyEarnedKeys]. Badges
  /// are never revoked, so this function only ever adds, never removes.
  static List<String> evaluateNewBadges({
    required int streak,
    required int points,
    required Set<String> alreadyEarnedKeys,
  }) {
    final newlyEarned = <String>[];
    for (final def in TuningConstants.badgeDefinitions) {
      if (alreadyEarnedKeys.contains(def.key)) continue;
      final met = switch (def.kind) {
        BadgeKind.streak => streak >= def.threshold,
        BadgeKind.points => points >= def.threshold,
      };
      if (met) newlyEarned.add(def.key);
    }
    return newlyEarned;
  }
}
