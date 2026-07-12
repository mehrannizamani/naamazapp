import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/models/prayer_status.dart';
import '../../../domain/models/prayer_type.dart';

class PrayerActionCard extends StatelessWidget {
  final PrayerType prayerType;
  final DateTime? time;
  final PrayerStatus? currentStatus;
  final bool enabled;
  final ValueChanged<PrayerStatus> onMark;

  const PrayerActionCard({
    super.key,
    required this.prayerType,
    required this.time,
    required this.currentStatus,
    required this.enabled,
    required this.onMark,
  });

  @override
  Widget build(BuildContext context) {
    // Prayer times are true UTC instants; toLocal() converts to the
    // device's local time-of-day for display (see NextPrayerBanner).
    final timeStr = time == null ? '' : DateFormat.jm().format(time!.toLocal());
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  prayerType.label,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(timeStr),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('Prayed'),
                  selected: currentStatus == PrayerStatus.prayed,
                  onSelected:
                      enabled ? (_) => onMark(PrayerStatus.prayed) : null,
                ),
                ChoiceChip(
                  label: const Text('In Congregation'),
                  selected: currentStatus == PrayerStatus.prayedCongregation,
                  onSelected: enabled
                      ? (_) => onMark(PrayerStatus.prayedCongregation)
                      : null,
                ),
                ChoiceChip(
                  label: const Text('Missed (Qaza)'),
                  selected: currentStatus == PrayerStatus.qaza,
                  onSelected:
                      enabled ? (_) => onMark(PrayerStatus.qaza) : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
