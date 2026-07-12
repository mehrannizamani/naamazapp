import 'prayer_status.dart';
import 'prayer_type.dart';

/// A lightweight, Drift-independent view of a single prayer record, used by
/// the pure functions in domain/logic so they have zero dependency on the
/// database layer and stay trivially unit-testable.
class PrayerRecordSnapshot {
  final DateTime prayerDate;
  final PrayerType prayerType;
  final PrayerStatus status;

  const PrayerRecordSnapshot({
    required this.prayerDate,
    required this.prayerType,
    required this.status,
  });
}
