import 'package:drift/drift.dart';

/// Single-row table (id is always 0) holding household-wide configuration.
/// City data itself is not a DB table — cityId references the bundled
/// assets/data/cities_pk.json loaded by CityRepository.
class HouseholdSettings extends Table {
  IntColumn get id => integer().withDefault(const Constant(0))();
  TextColumn get cityId => text()();
  TextColumn get calculationMethod => text()();
  TextColumn get madhab => text().withDefault(const Constant('hanafi'))();
  TextColumn get masterPinHash => text()();
  TextColumn get masterPinSalt => text()();

  /// Watermark for the automatic qaza backfill (see QazaBackfillService).
  /// Null means household setup hasn't run yet or the first day hasn't been
  /// processed.
  DateTimeColumn get lastProcessedDate => dateTime().nullable()();

  IntColumn get streakGraceMinutes => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}
