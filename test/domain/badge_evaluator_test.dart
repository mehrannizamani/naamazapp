import 'package:family_prayer_tracker/domain/logic/badge_evaluator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BadgeEvaluator', () {
    test('awards a streak badge when threshold met', () {
      final newBadges = BadgeEvaluator.evaluateNewBadges(
        streak: 3,
        points: 0,
        alreadyEarnedKeys: {},
      );
      expect(newBadges, contains('starter_3'));
    });

    test('does not re-award an already earned badge', () {
      final newBadges = BadgeEvaluator.evaluateNewBadges(
        streak: 3,
        points: 0,
        alreadyEarnedKeys: {'starter_3'},
      );
      expect(newBadges, isNot(contains('starter_3')));
    });

    test('awards a points badge when threshold met', () {
      final newBadges = BadgeEvaluator.evaluateNewBadges(
        streak: 0,
        points: 100,
        alreadyEarnedKeys: {},
      );
      expect(newBadges, contains('points_100'));
    });

    test('awards multiple newly-met badges at once', () {
      final newBadges = BadgeEvaluator.evaluateNewBadges(
        streak: 7,
        points: 100,
        alreadyEarnedKeys: {},
      );
      expect(newBadges, containsAll(['starter_3', 'consistent_7', 'points_100']));
    });
  });
}
