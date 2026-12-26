# BrewLog architecture

Offline-first Flutter app. No backend, no accounts, no analytics.
All state lives in one Drift/SQLite database on-device.

## Layers

```
lib/
  domain/
    models/   immutable records (core + lab_records), enums, preferences
    logic/    pure calculators: freshness, units, query, stats, backup
              serializer, extraction, grinder analyzer, water chemistry,
              timer engine, flavour lexicon, storage tracker, forecast,
              cost analytics, recipe versioning, maintenance scheduler,
              wishlist organizer, reminder digest, CSV exporter,
              full backup, brew correlations, saved filters, photo timeline
  data/
    brewlog_database.dart   Drift schema (v2), migrations, FK pragmas
    brewlog_repository.dart core CRUD, transactional dose ledger, backup
    lab_repository.dart     Lab CRUD + id-preserving restore
  state/
    brewlog_controller.dart reactive slices (core streams + lab lists),
                            preferences, full backup/snapshots
  theme/      locked palette + Material 3 light/dark themes
  widgets/    Phosphor shim, animated primitives, charts, components,
              lab/ shared lab components + brew-control/scatter/wheel
  screens/    core screens + lab/ module screens + hub
```

## Data model

Schema v1: beans, methods, brews, recipes, equipment, settings.
Schema v2 (Lab): extraction readings, grinder setting logs, water
recipes, timer steps/laps, flavour entries, storage events, maintenance
tasks, wishlist items, roasters, recipe versions, experiments, saved
filters, brew photos, backup snapshots, plus digest/low-stock
preference columns. Migration creates new tables/columns in place;
v1 rows are untouched and v1 JSON backups still import.

Foreign keys: `ON DELETE SET NULL` where history must survive (brews,
readings, entries), `CASCADE` where a record is meaningless alone
(storage events, recipe versions). `PRAGMA foreign_keys = ON` always.

## Invariants

- Starts empty: zero seeded domain rows. Reference taxonomies (flavour
  lexicon, water presets, extraction ideal box) are static copy only.
- Dose ledger: logging deducts dose from the bag, editing reconciles
  deltas/bean swaps, deleting restores — all transactional, clamped to
  `[0, bagSize]`.
- Ratio is always derived (`yield / dose`), never stored stale.
- Internal units are grams and Celsius; display units convert at UI.
- Phosphor icons only (bundled MIT TTFs via a local shim); zero
  Material `Icons.` in `lib/`. Fonts Lora + Work Sans (OFL, bundled).
- Palette contrast rules: Caramel/Sage are fills/rings/charts only;
  small text uses Caramel Deep, Sage Deep, Berry, or Ink.

## Backup formats

- Core JSON v1: strict schema + foreign-key validation on import.
- Full JSON v2: `{app, exportVersion: 2, exportedAt, core, lab}` with
  every Lab table; FNV-1a checksum on snapshots, verified pre-restore.
- CSV: RFC-4180 escaping for beans, brews, and lab records.
- Clear-all wipes core + lab data but keeps backup snapshots and
  preferences, as a rollback path.

## Verification

`flutter analyze` clean and the full `flutter test -j 1` suite are the
ship gate. Release APKs build on GitHub Actions (Temurin JDK 21,
Flutter 3.50.4) because the build VM blocks Gradle's localhost socket.
