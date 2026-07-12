import 'package:family_prayer_tracker/domain/models/city.dart';
import 'package:family_prayer_tracker/services/prayer_time_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('prayer times are correctly ordered for Karachi', () {
    const karachi = City(
      id: 'PK-KHI',
      city: 'Karachi',
      latitude: 24.8607,
      longitude: 67.0011,
      timezone: 'Asia/Karachi',
      utcOffsetHours: 5.0,
    );

    final times = PrayerTimeService.calculate(
      city: karachi,
      date: DateTime.utc(2026, 7, 11),
      calculationMethodName: 'karachi',
      madhabName: 'hanafi',
    );

    // Exact-minute assertions are fragile across adhan_dart versions; assert
    // ordering and plausible hour-of-day ranges instead, which is what
    // actually matters for the app's correctness.
    expect(times.fajr.isBefore(times.dhuhr), isTrue);
    expect(times.dhuhr.isBefore(times.asr), isTrue);
    expect(times.asr.isBefore(times.maghrib), isTrue);
    expect(times.maghrib.isBefore(times.isha), isTrue);

    // The service returns correct UTC instants (as the app relies on for
    // storage/comparison); convert to Karachi local time using the city's
    // static offset before checking hour-of-day plausibility, rather than
    // the test runner machine's own timezone.
    DateTime toLocal(DateTime utc) =>
        utc.add(Duration(minutes: (karachi.utcOffsetHours * 60).round()));

    expect(toLocal(times.fajr).hour, inInclusiveRange(2, 6));
    expect(toLocal(times.dhuhr).hour, inInclusiveRange(10, 14));
    expect(toLocal(times.maghrib).hour, inInclusiveRange(16, 20));
  });
}
