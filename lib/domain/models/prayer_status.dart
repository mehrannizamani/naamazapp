/// A prayer's recorded status for a given day. There is deliberately no
/// "notRecorded" value: a prayer that hasn't been marked yet simply has no
/// row in the database (see DailyPrayerRecords in app_database.dart) rather
/// than a row with a placeholder status.
enum PrayerStatus { prayed, prayedCongregation, qaza }
