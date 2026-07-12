import '../data/city_repository.dart';
import '../data/db/app_database.dart';
import '../data/db/daos/settings_dao.dart';
import 'qaza_backfill_service.dart';

/// Runs once, before the first frame: loads bundled city data and, if
/// household setup has already happened, runs the automatic qaza backfill.
/// Wired into main.dart behind a FutureProvider so the UI can show a brief
/// loading state while this completes.
class AppBootstrapService {
  final AppDatabase db;
  final SettingsDao settingsDao;
  final QazaBackfillService qazaBackfillService;
  final CityRepository cityRepository;

  AppBootstrapService({
    required this.db,
    required this.settingsDao,
    required this.qazaBackfillService,
    required this.cityRepository,
  });

  Future<void> bootstrap() async {
    await cityRepository.load();

    final settings = await settingsDao.getSettings();
    if (settings == null) return; // first-run setup screen will handle this

    final city = cityRepository.byId(settings.cityId);
    if (city == null) return;

    await qazaBackfillService.runBackfill(city.utcOffsetHours);
  }
}
