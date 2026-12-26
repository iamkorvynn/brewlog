# BrewLog Build Log

Date: 2026-12-26
Toolchain: Flutter 3.50.4 / Dart 3.14.4 (`source ~/workspace/toolchains/env.sh`, `GRADLE_USER_HOME=$HOME/.gradle`)

## Summary of What Was Built

1. **Theme & Phosphor Icon Shim**
   - `lib/theme/brew_colors.dart` & `lib/theme/brew_theme.dart`: locked BrewLog palette from `DESIGN.md` (Espresso, Caramel/Caramel Deep, Latte, Cream, Ink, Sage/Sage Deep, Berry) with full Material 3 light & dark themes, Lora display font, Work Sans body font, 20dp cards, stadium chips, segmented buttons.
   - `lib/widgets/phosphor_shim.dart`: Flutter 3.50-compatible shim composing `IconData` directly against the bundled MIT Phosphor TTFs (Regular/Bold/Fill/Duotone). Every codepoint verified directly against `assets/fonts/Phosphor*.ttf`. Zero Material `Icons.` usages; no `cupertino_icons`.

2. **Domain Layer (`lib/domain/`)**
   - Models: `RoastLevel`, `EquipmentType`, `FreshnessStatus`, `FreshnessReport`, `AppPreferences`, `CoffeeBean`, `BrewMethod`, `BrewSession`, `BrewRecipe`, `EquipmentItem`, `BackupPayload`.
   - Pure logic:
     - `date_utils.dart` (DST-safe day math, week/month starts, `m:ss`/`h:mm:ss` format & parse, relative days)
     - `unit_converter.dart` (`g`/`oz`, `°C`/`°F`, ratio calc/formatting, rating formatting)
     - `freshness_calculator.dart` (Resting 0–3d, Peak 4–21d, Fading 22–35d, Stale 36+d, Unknown; ring progress; low-stock & attention alerts; clamped remaining delta math)
     - `validators.dart` (form validators, half-star rating steps, flavour tag deduplication)
     - `query_engine.dart` (search/filter/sort for beans & brews)
     - `stats_calculator.dart` (brews per method, overall/method/bean avg ratings, weekly/monthly consumption buckets, current/longest streaks, top tags, freshness alerts)
     - `backup_serializer.dart` (versioned JSON v1 export/import with strict schema, enum, range, duplicate-ID, and FK-reference validation)

3. **Data Layer (`lib/data/`)**
   - `brewlog_database.dart` + generated `brewlog_database.g.dart`: Drift/SQLite schema with `PRAGMA foreign_keys = ON`, indexes, `ON DELETE SET NULL` on bean/method/sourceBrew FKs (preserving tasting history), singleton `app_settings` row only — zero seeded domain rows.
   - `brewlog_repository.dart`: full CRUD for beans, methods, brews, recipes, equipment, preferences, atomic JSON import, clear-all data, and transactional remaining-grams ledger for brew log/edit/bean-swap/delete.

4. **State Layer (`lib/state/`)**
   - `brewlog_controller.dart`: reactive Drift stream controller with `BrewLogScope` (`InheritedNotifier`) and serialized in-flight preference write protection.

5. **Widgets & Screens (`lib/widgets/`, `lib/screens/`)**
   - Animated primitives (`BrewPageRoute`, `FadeSlideEntrance`, `AnimatedCounter`, `AnimatedDoubleCounter`, `AnimatedFreshnessRing`, `BouncyPress`, `GentleFloat`, `ShakingField`, `StarRatingDisplay`, `StarRatingPicker`, `EyebrowLabel`).
   - Hand-painted `CustomPainter` illustrations (`CoffeeCupMark`, `BrewIllustration`) and charts (`MethodBarChart`, `ConsumptionBarChart`, `RatingComparisonBars`) in the locked palette.
   - All 15 screens: Splash, 3-step Onboarding, AppShell, Home dashboard, Beans inventory, Bean detail, Add/Edit Bean, Brews log, Brew detail, Add/Edit Brew, Methods & Equipment (user-created only; suggested names in UI copy only), Recipes/Favourites, Stats, Settings, and Licences (reads bundled `assets/licenses/`).

6. **CI & Documentation**
   - `.github/workflows/release-apk.yml`: Temurin JDK 21, Flutter 3.50.4 pinned, pub get, analyze, `flutter test -j 1`, release APK build, upload artifact, and GitHub Release on `v*` tags (`BrewLog v1.0.0`, `RELEASE_NOTES.md`).
   - `README.md`, `RELEASE_NOTES.md` (with `TBD` placeholders for exact test/commit numbers per spec), and this `BUILD_LOG.md`.

## Design Decisions Documented

- **Method/bean deletion**: `ON DELETE SET NULL` preserves historical brew logs and stats while clearing removed references gracefully.
- **Equipment linkage**: Kept standalone in its own CRUD catalog (decoupled from individual brews).
- **Local notifications toggle**: Persisted boolean preference only (no background notification plugin added).
- **Local APK build**: Not executed locally per environment rules (Gradle daemon socket blocked on this VM); APK builds run on GitHub Actions.

## Verification Commands & Results

- `dart run build_runner build --delete-conflicting-outputs` → succeeded (`Built with build_runner/aot in 82s; wrote 37 outputs.`).
- `flutter analyze` → `No issues found! (ran in 6.7s)`
- `flutter test -j 1 -r compact` → `00:17 +231: All tests passed!` (231 tests: domain models/units/dates, freshness/validators, edge matrix, query/stats, backup serializer, in-memory Drift DB/repository transactions, and widget screens).
- `grep -rn "\bIcons\." lib/` → 0 occurrences.
- `grep -rn "cupertino_icons" lib/ pubspec.yaml` → 0 occurrences.
- Seed/demo/sample check in `lib/` → 0 hits.

## Issues Found & Fixed During Verification

1. Replaced `if (x != null) x` with Dart 3.14 null-aware `?x` in `lib/screens/brew_detail_screen.dart` to clear `use_null_aware_elements` lint info.
2. Wrapped `ListTile`/`SwitchListTile`/`ExpansionTile` card containers in `Material(type: MaterialType.transparency, clipBehavior: Clip.antiAlias)` in `lib/screens/settings_screen.dart` and `lib/screens/licences_screen.dart` so Material 3 ink splashes render without framework assertions.
3. Added `_prefsWriteVersion` guard in `lib/state/brewlog_controller.dart` so rapid consecutive preference updates (e.g., Dark + oz + °F) cannot be overwritten by a stale in-flight Drift stream emission.
4. Fixed two widget test selectors (`scrollUntilVisible` for off-screen "Recent brews" heading, exact `'Methods (1)'` tab finder).

## Lab expansion build (2026-12-26, same-day)

- Schema v2: 15 Lab tables + digest/low-stock preference columns,
  in-place migration from v1, Drift codegen regenerated.
- 15 Lab modules built in staged conventional commits (domain logic,
  screen, hub integration, tests, docs per module), partly via
  Antigravity CLI (grinder, water, tasting) and partly coordinator-coded
  (foundation, extraction, timer, storage, forecast, cost, versions,
  maintenance, wishlist, digest, export/backup, deep stats, library,
  accessibility), plus bean/brew/home/stats/settings integrations.
- Final verified numbers: 194 genuine conventional commits total;
  `flutter analyze` clean; `flutter test -j 1` 449 tests passing in
  GitHub Actions (run 51997789815 at 192 commits, before the two
  final documentation commits); release APK rebuilt from the final
  tagged commit via the JDK 21 workflow and attached to v1.0.0.
- Verification fixes along the way: tasting widget tests now create
  the Lab harness in `setUp` (fake-async deadlock), export CSV preview
  ExpansionTile wrapped in transparent Material, and the FNV-1a
  checksum formats hi/lo 32-bit halves so it is always 16 hex chars.
