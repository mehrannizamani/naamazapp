/// Helpers for computing the household's "prayer day" boundary, using a
/// static UTC offset (see City.utcOffsetHours) rather than device timezone,
/// since the device's own clock/timezone could be misconfigured while the
/// household's chosen city is the source of truth for prayer calculations.
class PrayerDayUtils {
  PrayerDayUtils._();

  /// Today's date (date-only, UTC-normalized) in the household's timezone.
  static DateTime currentPrayerDay(double utcOffsetHours) {
    final nowUtc = DateTime.now().toUtc();
    final local = nowUtc.add(Duration(minutes: (utcOffsetHours * 60).round()));
    return DateTime.utc(local.year, local.month, local.day);
  }

  static DateTime dateOnly(DateTime dateTime) =>
      DateTime.utc(dateTime.year, dateTime.month, dateTime.day);

  static DateTime addDays(DateTime date, int days) =>
      DateTime.utc(date.year, date.month, date.day + days);
}
