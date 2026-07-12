import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/utils/date_utils.dart';
import '../data/db/app_database.dart';
import 'dao_providers.dart';

final todayRecordsProvider =
    StreamProvider.family<List<DailyPrayerRecord>, String>((ref, memberId) {
  final today = PrayerDayUtils.dateOnly(DateTime.now());
  return ref
      .watch(prayerRecordsDaoProvider)
      .watchRecordsForDate(memberId, today);
});
