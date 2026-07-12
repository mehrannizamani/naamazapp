import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
import 'features/family_portal/family_portal_screen.dart';
import 'features/setup/first_run_setup_screen.dart';
import 'providers/service_providers.dart';
import 'providers/settings_providers.dart';

void main() {
  runApp(const ProviderScope(child: FamilyPrayerTrackerApp()));
}

class FamilyPrayerTrackerApp extends StatelessWidget {
  const FamilyPrayerTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Family Prayer Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const _AppRoot(),
    );
  }
}

/// Gates the whole app behind the one-time bootstrap (loads bundled city
/// data, runs the automatic qaza backfill) and then routes to first-run
/// setup or the Family Portal depending on whether HouseholdSettings exists.
class _AppRoot extends ConsumerWidget {
  const _AppRoot();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bootstrap = ref.watch(bootstrapFutureProvider);

    return bootstrap.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (err, stack) => Scaffold(
        body: Center(child: Text('Startup error: $err')),
      ),
      data: (_) {
        final settingsAsync = ref.watch(householdSettingsProvider);
        return settingsAsync.when(
          loading: () => const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
          error: (err, stack) => Scaffold(
            body: Center(child: Text('Startup error: $err')),
          ),
          data: (settings) {
            if (settings == null) {
              return const FirstRunSetupScreen();
            }
            return const FamilyPortalScreen();
          },
        );
      },
    );
  }
}
