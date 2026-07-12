# Family Prayer Tracker (Offline, Shared Android Device)

Offline Version 1 build. See `.claude/plans/family-prayer-tracker-shimmying-bentley.md` for the full design/plan this app was built from.

## Status

The `lib/`, `test/`, and `assets/` sources were hand-written **without a Flutter SDK available on the build machine**, so none of this has been compiled, code-generated, or run yet. Treat it as a first draft that needs the steps below before it will build.

## First-time setup (once Flutter is installed)

```bash
# 1. Add the Android platform scaffold (android/) without touching lib/ or pubspec.yaml,
#    since this project already has those. Run from the namaz_app directory:
flutter create --platforms=android .

# 2. Get packages
flutter pub get

# 3. Generate Drift's database code (required — app_database.dart and the DAO
#    files use `part '*.g.dart'` and will not compile until this runs)
dart run build_runner build --delete-conflicting-outputs

# 4. Run unit tests (pure domain logic — no device/emulator needed)
flutter test

# 5. Run on an emulator/device
flutter run
```

## Known things to double-check once the SDK is available

- `lib/services/prayer_time_service.dart` — written against the documented `adhan_dart` API, but not compiled against the actually-installed package version. If the constructor/enum names differ, fix them here; this is the only place that touches `adhan_dart`.
- `pubspec.yaml` dependency versions are pinned to what was current as of writing; bump if `flutter pub get` reports resolution conflicts.
- `assets/data/cities_pk.json` has ~18 major Pakistani cities with real coordinates; add more if needed.
