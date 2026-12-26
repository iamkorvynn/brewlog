# BrewLog Lab expansion — design notes

The Lab extends BrewLog from a logbook into a dialling-in workbench. Every
module follows the locked DESIGN.md rules: Espresso/Caramel/Latte/Cream/Ink/
Sage/Berry palette, Lora display + Work Sans body, Phosphor icons only,
animations on entrances/charts/micro-interactions, honest empty states with
one clear call to action, and an app that still starts completely empty —
no seeded, demo, or sample rows anywhere. Reference taxonomies (the flavour
lexicon, water target profiles, extraction ideal box) are static reference
copy, never user data.

## Architecture

- **Schema v2** adds typed Drift tables for lab records (extraction
  readings, grinder settings, water recipes, timer steps/laps, flavour
  entries, storage events, maintenance tasks, wishlist items, roasters,
  recipe versions, experiments, saved filters, brew photos, backup
  snapshots) plus digest/low-stock preference columns. Migration from v1
  creates the new tables and columns in place; existing rows are untouched.
- **Domain models** live in `lib/domain/models/lab_records.dart` as immutable
  records with `copyWith` and JSON round-trips for export.
- **Domain logic** per module lives in `lib/domain/logic/` as pure,
  testable calculators (extraction yield, mineral chemistry, timer engine,
  degassing model, forecasting, cost analytics, recipe diffing, maintenance
  scheduling, digest composition, CSV encoding, correlations).
- **Data** access is `lib/data/lab_repository.dart`, translating Drift rows
  to domain records. Foreign keys use `ON DELETE SET NULL` where history
  must survive (readings, settings, entries) and `CASCADE` where a record
  is meaningless without its parent (storage events, recipe versions).
- **State**: `BrewLogController` mirrors lab slices in memory alongside the
  original beans/methods/brews/recipes/equipment slices.
- **UI**: a sixth "Lab" tab hosts a hub grouped by Dial in / Taste & beans /
  Plan & care / Insights & data. Each module screen is a full screen with
  summary stats, animated charts where they earn their place, a validated
  entry form, and empty/loading/error states.

## Module list

1. Extraction & yield calculator with TDS entry and brew-control chart.
2. Grinder settings log per bean/method with dial-in history.
3. Water recipe / mineral calculator (GH/KH from salts, target profiles).
4. Guided brew timer with step-by-step mode and lap splits.
5. Tasting wheel / flavour lexicon tagging with palate trends.
6. Bean freshness & degassing tracker with freeze/thaw log.
7. Inventory reorder forecasting from consumption.
8. Cost-per-cup analytics.
9. Recipe versioning with diff and experiment A/B notes.
10. Equipment maintenance / descale schedules.
11. Café & beans wishlist plus roaster directory.
12. Reminder digest (freshness, stock, maintenance, peak windows).
13. CSV export and backup versioning with checksummed snapshots.
14. Deep stats: rating correlations vs ratio/temperature/grind/time.
15. Accessibility pass, saved filters, and photo timeline.

## Status

All 15 modules shipped in v1.0.0: extraction, grinder, water, timer,
tasting, storage, forecast, cost, versions/experiments, maintenance,
wishlist/roasters, digest, CSV/backup, deep stats, and
filters/photos/accessibility — plus bean/brew/home/stats/settings
integrations, hub search, and onboarding. See `docs/USER_GUIDE.md`
and `docs/ARCHITECTURE.md`.
