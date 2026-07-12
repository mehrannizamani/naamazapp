import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/prayer_time_service.dart';
import 'settings_providers.dart';

final todayPrayerTimesProvider = Provider<DailyPrayerTimes?>((ref) {
  final settingsAsync = ref.watch(householdSettingsProvider);
  final cities = ref.watch(citiesProvider);

  return settingsAsync.maybeWhen(
    data: (settings) {
      if (settings == null) return null;
      final city = cities.firstWhereOrNull((c) => c.id == settings.cityId);
      if (city == null) return null;
      return PrayerTimeService.calculate(
        city: city,
        date: DateTime.now(),
        calculationMethodName: settings.calculationMethod,
        madhabName: settings.madhab,
      );
    },
    orElse: () => null,
  );
});
