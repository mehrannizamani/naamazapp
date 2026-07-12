import 'package:drift/drift.dart';

import '../../../domain/models/prayer_type.dart';
import '../app_database.dart';
import '../tables/qaza_completion_events_table.dart';

part 'qaza_dao.g.dart';

@DriftAccessor(tables: [QazaCompletionEvents])
class QazaDao extends DatabaseAccessor<AppDatabase> with _$QazaDaoMixin {
  QazaDao(super.db);

  Future<int> countCompletions(String memberId, PrayerType type) async {
    final rows = await (select(qazaCompletionEvents)
          ..where(
            (e) => e.memberId.equals(memberId) & e.prayerType.equalsValue(type),
          ))
        .get();
    return rows.length;
  }

  Future<void> logCompletion(String memberId, PrayerType type) {
    return into(qazaCompletionEvents).insert(
      QazaCompletionEventsCompanion.insert(
        memberId: memberId,
        prayerType: type,
      ),
    );
  }
}
