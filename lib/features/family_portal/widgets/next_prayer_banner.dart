import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../services/prayer_time_service.dart';

class NextPrayerBanner extends StatelessWidget {
  final DailyPrayerTimes prayerTimes;

  const NextPrayerBanner({super.key, required this.prayerTimes});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final entries = <MapEntry<String, DateTime>>[
      MapEntry('Fajr', prayerTimes.fajr),
      MapEntry('Dhuhr', prayerTimes.dhuhr),
      MapEntry('Asr', prayerTimes.asr),
      MapEntry('Maghrib', prayerTimes.maghrib),
      MapEntry('Isha', prayerTimes.isha),
    ];
    final next = entries.firstWhere(
      (e) => e.value.isAfter(now),
      orElse: () => entries.first,
    );
    // Prayer times are true UTC instants; DateFormat reads a DateTime's raw
    // wall-clock fields without converting, so toLocal() is required here to
    // display the device's local time-of-day rather than the UTC hour.
    final timeStr = DateFormat.jm().format(next.value.toLocal());

    return Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.access_time),
            const SizedBox(width: 12),
            Text('Next: ${next.key} at $timeStr'),
          ],
        ),
      ),
    );
  }
}
