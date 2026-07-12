import 'package:adhan_dart/adhan_dart.dart';

import '../domain/models/city.dart';

class DailyPrayerTimes {
  final DateTime fajr;
  final DateTime dhuhr;
  final DateTime asr;
  final DateTime maghrib;
  final DateTime isha;

  const DailyPrayerTimes({
    required this.fajr,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
  });
}

/// Wraps the `adhan_dart` package (v1.2.0 API, verified against the
/// installed package source) for fully offline prayer time calculation.
class PrayerTimeService {
  PrayerTimeService._();

  static DailyPrayerTimes calculate({
    required City city,
    required DateTime date,
    required String calculationMethodName,
    required String madhabName,
  }) {
    final coordinates = Coordinates(city.latitude, city.longitude);
    final params = _resolveParameters(calculationMethodName);
    params.madhab = madhabName == 'hanafi' ? Madhab.hanafi : Madhab.shafi;

    final prayerTimes = PrayerTimes(
      date: DateTime.utc(date.year, date.month, date.day),
      coordinates: coordinates,
      calculationParameters: params,
    );

    return DailyPrayerTimes(
      fajr: prayerTimes.fajr,
      dhuhr: prayerTimes.dhuhr,
      asr: prayerTimes.asr,
      maghrib: prayerTimes.maghrib,
      isha: prayerTimes.isha,
    );
  }

  static CalculationParameters _resolveParameters(String name) {
    switch (name) {
      case 'karachi':
        return CalculationMethodParameters.karachi();
      case 'muslimWorldLeague':
        return CalculationMethodParameters.muslimWorldLeague();
      case 'ummAlQura':
        return CalculationMethodParameters.ummAlQura();
      case 'egyptian':
        return CalculationMethodParameters.egyptian();
      default:
        return CalculationMethodParameters.karachi();
    }
  }
}
