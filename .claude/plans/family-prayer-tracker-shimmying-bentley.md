# Family Prayer Tracker (Offline, Shared Android Device) — Version 1

## Context

The user wants a fully offline Family Prayer Tracker app for a single shared Android device kept in a common area of the house. Every family member logs their own prayers (Fajr/Dhuhr/Asr/Maghrib/Isha) via a profile + 4-digit PIN, tracks streaks/points/badges, and can log missed prayers (Qaza) and later mark them made up. Parents get a Master-PIN-protected Admin Panel for family reports, a reward store, and member management. The whole system must work with zero internet connectivity — prayer times are computed locally, and "yesterday's" unmarked prayers must be auto-detected as Qaza the next time the app is opened (no guaranteed background execution on a shared device).

The working directory `D:\Python\panaversity\namaz_app` is **completely empty** — this is a greenfield build. Below is the confirmed tech stack and a concrete implementation plan.

**Confirmed decisions (from user):**
- Framework: **Flutter (Dart)**, Android-only target.
- Prayer times: **`adhan_dart`** package (offline astronomical calculation).
- Location input: **manual city picker** from a bundled offline list — no GPS/internet.
- City list scope: **Pakistan** (major cities), timezone `Asia/Karachi`, default calculation method **Karachi (University of Islamic Sciences)**.
- Local DB: **Drift** (type-safe reactive SQL over sqlite3).
- State management: **Riverpod**.
- Avatars: **generated in-code** (color + icon/emoji per member) — no external image assets to source.
- Scope: build the **full V1 feature set** in one implementation pass (not phased).

---

## 1. Dependencies (`pubspec.yaml`)

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_riverpod: ^2.5.1
  riverpod_annotation: ^2.3.5
  drift: ^2.18.0
  sqlite3_flutter_libs: ^0.5.24   # ships native sqlite3.so for Android
  path_provider: ^2.1.3
  path: ^1.9.0
  crypto: ^3.0.5                  # PIN hashing (see §7)
  intl: ^0.19.0
  collection: ^1.18.0
  uuid: ^4.4.0
  adhan_dart: ^1.0.4              # verify latest version at scaffold time

dev_dependencies:
  flutter_test:
    sdk: flutter
  build_runner: ^2.4.11
  drift_dev: ^2.18.0
  riverpod_generator: ^2.4.0
  flutter_lints: ^4.0.0
```

No `sqflite` (Drift owns the DB), no `image_picker`/asset avatar packages (avatars are generated), no `bcrypt`/`argon2` (see §7), no `go_router` (shallow, mostly-linear navigation — plain `Navigator` with named routes is enough), no `local_auth`/`flutter_secure_storage` (PINs identify *which family member*, not an OS-level gate).

---

## 2. Project structure

```
lib/
├── main.dart
├── core/
│   ├── theme/                     # app_theme.dart, app_colors.dart
│   ├── constants/
│   │   ├── tuning_constants.dart  # streak/points/badge knobs (§6)
│   │   └── route_names.dart
│   └── utils/
│       ├── date_utils.dart        # "prayer day" boundary helpers
│       ├── pin_hasher.dart        # salt + hash (§7)
│       └── avatar_utils.dart      # generated avatar (color+icon) rendering
├── data/
│   ├── db/
│   │   ├── app_database.dart
│   │   ├── tables/                # members, daily_prayer_records, qaza_completion_events, rewards, household_settings, member_badges
│   │   └── daos/
│   └── city_repository.dart       # loads assets/data/cities_pk.json
├── domain/
│   ├── models/                    # prayer_type.dart, prayer_status.dart, member_role.dart, badge.dart, city.dart
│   └── logic/                     # pure, unit-testable — no Drift/Riverpod imports
│       ├── streak_calculator.dart
│       ├── points_calculator.dart
│       ├── badge_evaluator.dart
│       └── qaza_detector.dart
├── services/
│   ├── prayer_time_service.dart   # wraps adhan_dart
│   ├── qaza_backfill_service.dart # orchestrates §5 algorithm
│   ├── streak_badge_service.dart  # orchestrates §6
│   └── app_bootstrap_service.dart # runs on launch: open DB, run backfill
├── providers/                     # db, members, prayer_records, prayer_time, qaza, rewards, settings, session
└── features/
    ├── family_portal/
    ├── pin_auth/
    ├── prayer_zone/
    ├── qaza_manager/
    └── admin/
        ├── family_report/
        ├── reward_store/
        └── member_management/
assets/
└── data/cities_pk.json
test/
├── domain/                        # streak_calculator_test.dart, badge_evaluator_test.dart, qaza_detector_test.dart
└── services/prayer_time_service_test.dart
```

`domain/logic` has zero Flutter/Drift/Riverpod imports so streak/qaza logic is unit-testable without a DB/widget harness. `services/` wires that pure logic to Drift DAOs and Riverpod; `providers/` only compose (watch DAO stream → view model), no business logic.

---

## 3. Drift schema

- **Members**: `id` (uuid text, PK), `name`, `avatarColor` (int/hex), `avatarIcon` (text key into a fixed icon set), `pinHash`, `pinSalt`, `role` (parent/child enum), `totalPoints` (denormalized cache, recomputed by streak/points service), `createdAt`, `isArchived` (soft-delete, preserves FK history).
- **MemberBadges**: `id` (autoinc), `memberId` (FK), `badgeKey`, `earnedAt`; unique on `(memberId, badgeKey)` — badges earned once, never revoked.
- **DailyPrayerRecords**: `id` (autoinc), `memberId` (FK), `prayerDate` (date, normalized to household-timezone midnight), `prayerType` (enum), `status` (enum: prayed / prayedCongregation / qaza — `notRecorded` is never inserted, absence = not yet recorded), `recordedAt`, `autoRecorded` (bool — true if written by qaza backfill). Unique on `(memberId, prayerDate, prayerType)`.
- **QazaCompletionEvents**: `id` (autoinc), `memberId` (FK), `prayerType`, `completedAt`, `sourceDailyRecordId` (nullable FK — unused in V1 UI, reserved). "Qaza count" is **derived**, not stored: `count(DailyPrayerRecords status=qaza) - count(QazaCompletionEvents)` per member+prayerType — avoids a denormalized counter drifting out of sync, and keeps the original `qaza` record intact for historical reporting when a make-up event is logged.
- **Rewards**: `id` (autoinc), `name`, `description`, `pointsThreshold`, `createdByMemberId` (nullable FK), `createdAt`, `isActive` (soft-delete).
- **HouseholdSettings** (single row, `id=0`): `cityId` (references bundled JSON, not a DB table), `calculationMethod`, `madhab`, `masterPinHash`/`masterPinSalt`, `lastProcessedDate` (nullable — watermark for qaza backfill, §5), `streakGraceMinutes` (example tunable).

DB opened via `NativeDatabase.createInBackground` (keeps DB I/O off the UI isolate), file at `path_provider` app documents dir. `schemaVersion = 1`, `onCreate: (m) => m.createAll()`.

---

## 4. Bundled city list (Pakistan)

`assets/data/cities_pk.json` — major Pakistani cities with real lat/long, all `timezone: "Asia/Karachi"`, `utcOffsetHours: 5.0` (static offset — Pakistan does not observe DST, so no `timezone`/tzdata package is needed):

```json
[
  { "id": "PK-KHI", "city": "Karachi", "latitude": 24.8607, "longitude": 67.0011, "timezone": "Asia/Karachi", "utcOffsetHours": 5.0 },
  { "id": "PK-LHE", "city": "Lahore", "latitude": 31.5497, "longitude": 74.3436, "timezone": "Asia/Karachi", "utcOffsetHours": 5.0 },
  { "id": "PK-ISB", "city": "Islamabad", "latitude": 33.6844, "longitude": 73.0479, "timezone": "Asia/Karachi", "utcOffsetHours": 5.0 }
]
```
Plan includes populating this with ~15-20 major cities (Karachi, Lahore, Islamabad, Rawalpindi, Faisalabad, Multan, Peshawar, Quetta, Sialkot, Hyderabad, Gujranwala, etc.) with real coordinates. Default `calculationMethod` = `karachi` (University of Islamic Sciences), `madhab` = `hanafi` (common default for Pakistan).

`data/city_repository.dart` loads this once at startup into memory (Riverpod provider) — no DB table needed for city data.

---

## 5. Automatic Qaza Detection

**State:** one field — `HouseholdSettings.lastProcessedDate`.

**When it runs:** once, synchronously before first frame, in `app_bootstrap_service.dart` (called from `main.dart`, behind a brief loading state).

**Algorithm:**
1. If `lastProcessedDate == null` (first launch ever): set it to today, return — nothing to backfill.
2. If `lastProcessedDate == today`: no-op (already processed this launch/day).
3. Otherwise, for each date `d` from `lastProcessedDate` up to (not including) `today`:
   - For each active member × each of the 5 prayer types: if no `DailyPrayerRecords` row exists for `(member, d, prayerType)`, insert one with `status=qaza, autoRecorded=true` (idempotent via `insertOrIgnore` + the table's unique constraint).
   - After each date's inserts commit (one Drift transaction per date), call `streak_badge_service.recompute` for each member for that date, then advance `lastProcessedDate = d + 1 day`.
4. Cap the loop at `TuningConstants.maxBackfillDays` (e.g. 60) to bound startup latency on extreme gaps (still advance the watermark to today).

A day is never marked processed until the *next* calendar day has begun, so a day is always fully over before being backfilled. Per-date transactions + idempotent inserts mean an app kill mid-backfill is safely resumable with no duplicate/missed days. No `WorkManager`/background service is used — this "catch-up on next launch" pattern is the correct fit given the device may not run the app in the background.

---

## 6. Streak, Points, Badges (tunable defaults)

All in `core/constants/tuning_constants.dart`:
- Points: 10/prayer prayed on time, 15/prayer in congregation, 3/qaza completed (make-up), 0 penalty for qaza (no negative points — avoids demoralizing kids).
- Streak: a day counts toward the streak only if all 5 prayers are `prayed` or `prayedCongregation` (congregation counts same as prayed for streak eligibility, only affects points). Any `qaza` on a day breaks the streak. Today only joins the streak once all 5 are marked — before that, UI shows "streak as of yesterday" + in-progress indicator, not an early increment.
- Badges: streak badges (3/7/30 days) and points badges (100/500), each earned once and never revoked, defined as data (`badgeDefinitions` list) not hardcoded logic.

Computed in `domain/logic/streak_calculator.dart` / `points_calculator.dart` / `badge_evaluator.dart` (pure functions), orchestrated by `services/streak_badge_service.dart`, triggered on every `DailyPrayerRecords`/`QazaCompletionEvents` write (both user taps and backfill inserts) — event-driven recompute, not a timer. Points use a full re-sum each time (not incremental) for self-healing correctness (e.g. if a user corrects a mis-tapped status).

---

## 7. PIN security

`core/utils/pin_hasher.dart`: SHA-256 (via `crypto`) over `salt:pin`, with a per-member (and per-household master PIN) random salt from `Random.secure()`. Stored as `pinHash`/`pinSalt` columns — never plaintext, never logged.

No bcrypt/argon2: the threat model here is physical access to the same device the sqlite file lives on, not a remote attacker harvesting a credential DB over the network — SHA-256+salt prevents casual cleartext exposure (e.g. someone opening the sqlite file in a DB browser) without adding a KDF dependency the threat model doesn't call for. No lockout/rate-limiting in V1 (a shared family device shouldn't lock out a child mistyping a PIN a few times).

Master PIN set during first-run setup, changeable from Admin Panel → Member Management (requires re-entering current master PIN).

---

## 8. Avatars (generated, no external assets)

`core/utils/avatar_utils.dart`: each member has an `avatarColor` (chosen from a fixed palette) and `avatarIcon` (chosen from a fixed set of Material `IconData`, e.g. person/star/moon/sun/book/heart icons appropriate for a prayer app) stored on the `Members` row. Rendered everywhere as a `CircleAvatar` with that color + icon. Member Management's add/edit dialog offers a color swatch grid + icon grid picker — fully self-contained, no image assets or permissions needed.

---

## 9. Screen-by-screen build order

1. **Scaffolding** — `flutter create --platforms=android`, apply folder structure, `pubspec.yaml`, `flutter pub get`.
2. **Data layer** — Drift tables/DAOs/`app_database.dart`, domain models; run `build_runner`; verify DB opens and a row round-trips.
3. **Pure domain logic** — streak/points/badge/qaza-detector functions + unit tests (no DB/UI needed yet).
4. **Services + providers** — `prayer_time_service` (adhan_dart integration point — verify exact constructor against installed package version), `qaza_backfill_service`, `streak_badge_service`, `app_bootstrap_service`, Riverpod providers wired to DAOs.
5. **City data + first-run setup** — `city_repository.dart`, a first-run screen (city picker + calculation method + master PIN creation) writing the single `HouseholdSettings` row.
6. **Family Portal** — member profile card grid (generated avatars), current date, today's prayer times, next-prayer banner; empty state routes to Admin if no members exist yet.
7. **PIN Auth** — generic PIN entry screen (member mode / master-admin mode), hash-compare against stored salt+hash.
8. **My Prayer Zone** — status bar (streak/points/badges), 5 prayer cards × 3 action buttons, buttons disabled until that prayer's time has arrived (via `prayer_time_service`), each tap upserts a record then triggers streak/badge recompute. Logout clears session.
9. **Qaza Manager** — derived per-prayer-type qaza counts for the logged-in member; "Completed Qaza" inserts a `QazaCompletionEvents` row (only if count > 0) and triggers recompute.
10. **Admin Panel** — Family Report (weekly % per member from `DailyPrayerRecords`, drill into individual history), Reward Store (CRUD on `Rewards`), Member Management (add/edit member incl. avatar picker, reset PIN, archive; also where City/Method settings are editable post-setup). First member is created here on a fresh install.
11. **Polish** — confirm bootstrap backfill runs before Family Portal renders (with loading state for large gaps), empty states, app icon/theme.

---

## 10. Verification

**Unit tests** (`flutter_test`, pure logic — no DB/widget harness needed):
- `streak_calculator_test.dart`: consecutive prayed days, a qaza breaking the streak mid-run, congregation counting same as prayed, in-progress-today not counted early, empty history.
- `qaza_detector_test.dart` (highest-value, most correctness-critical): single missed day → 5 qaza rows; multi-day gap (e.g. 5 days) → correct rows for each date, none for today; re-running an already-processed range is a no-op (idempotency); partially-marked day only backfills the blank prayers; first-launch produces zero qaza; `maxBackfillDays` cap respected.
- `badge_evaluator_test.dart`: correct new badges returned, already-earned badges not re-awarded.
- `prayer_time_service_test.dart`: known lat/long/date/method → assert ordering (Fajr < sunrise < Dhuhr < Asr < Maghrib < Isha) and plausible hour ranges (avoids fragile exact-minute assertions across library versions).
- `points_calculator_test.dart`: re-sum matches hand-computed totals for a mixed prayed/congregation/qaza-completed record set.

**Manual end-to-end walkthrough** (`flutter run` on an Android emulator):
1. Fresh install → first-run setup (city, method, master PIN) appears once, not again on relaunch.
2. Admin Panel → add 2-3 members with generated avatars/PINs/roles → Family Portal shows their cards + today's prayer times + next-prayer banner.
3. Tap a member → wrong PIN rejected → correct PIN → My Prayer Zone (streak 0/points 0/no badges initially).
4. Mark all 5 prayers "Prayed" → points increase correctly, streak reflects the implemented same-day rule.
5. Mark a prayer "Missed (Qaza)" for another member → Qaza Manager shows count 1 → "Completed Qaza" → count 0, original `qaza` record unchanged, a `QazaCompletionEvents` row logged.
6. Admin → Family Report reflects the marks from steps 4-5; Reward Store CRUD works.
7. **Day-boundary simulation**: temporarily set the emulator's system clock forward 1-2 days (or a debug-only, `kDebugMode`-gated button that rewinds `HouseholdSettings.lastProcessedDate`), relaunch, confirm prior unmarked prayers became `qaza`, watermark advanced, and a previously-perfect streak now shows broken. Remove/gate this debug affordance before considering V1 done.
8. Force-stop mid multi-day backfill, relaunch, confirm no duplicate/missing qaza rows (idempotent resume).

### Critical files
- `lib/data/db/app_database.dart` — Drift wiring, foundation for everything else.
- `lib/domain/logic/qaza_detector.dart` — correctness-critical backfill algorithm, most heavily tested.
- `lib/services/qaza_backfill_service.dart` — orchestrates the detector against the DB using the watermark; runs every launch.
- `lib/services/prayer_time_service.dart` — the `adhan_dart` integration point.
- `lib/domain/logic/streak_calculator.dart` — encodes the streak rules from §6.
- `pubspec.yaml` — dependency set + asset registration; gates everything else compiling.
- `assets/data/cities_pk.json` — Pakistan city data, needed before first-run setup works.
