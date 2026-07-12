import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/db/app_database.dart';
import '../domain/models/city.dart';
import 'dao_providers.dart';
import 'service_providers.dart';

final householdSettingsProvider = StreamProvider<HouseholdSetting?>((ref) {
  return ref.watch(settingsDaoProvider).watchSettings();
});

final citiesProvider = Provider<List<City>>((ref) {
  return ref.watch(cityRepositoryProvider).cities;
});
