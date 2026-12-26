# BrewLog

Offline-first coffee brewing tracker built with Flutter, Material 3, and Drift/SQLite.

## Features

- **Coffee beans inventory**: Create, edit, finish, archive, and delete bags with name, roaster, origin, roast date, roast level, bag size, remaining weight, price, notes, and optional photo (`image_picker` with Phosphor fallback). Freshness bands are computed automatically from roast date (**Resting**: 0–3d, **Peak**: 4–21d, **Fading**: 22–35d, **Stale**: 36+d, **Unknown**: missing/future date).
- **User-created brew methods**: Starts empty with zero seeded rows. Suggested names (espresso, pour over, French press, AeroPress, moka, cold brew) appear only as UI hint copy. Deleting a method sets `methodId` to `NULL` on linked brews and recipes (`ON DELETE SET NULL`), preserving brew history.
- **Brew session logging**: Bean, method, date/time, dose, yield (live animated `1:X` ratio readout), water temp, grind setting, brew time (`m:ss` or seconds), half-star rating (`1.0–5.0`), tasting notes, flavour tags, and favourite toggle. Transactional inventory accounting deducts dose on log, reconciles deltas or bean swaps on edit, and restores dose on delete (clamped to `[0, bagSize]`).
- **Recipes & favourites**: Save a brew session as a reusable recipe, manage saved recipes, brew directly from a recipe prefill, and view favourited brews.
- **Standalone equipment list**: CRUD inventory for grinders, kettles, brewers, scales, and accessories (kept standalone and decoupled from individual brew sessions).
- **Home dashboard & stats**: Animated counters, freshness/stock alerts, brews-per-method animated bars, rating averages overall / by method / by bean, weekly & monthly consumption charts, brew streaks, and top flavour tags.
- **Search, filter, and sort**: Full query controls for beans (text, roast level, freshness, finished/archived toggle, 5 sort orders) and brews (text, method, bean, min rating, favourites, 5 sort orders).
- **Settings & portable backup**: Persisted theme (`system`/`light`/`dark`), units (`g`/`oz`, `°C`/`°F`), local reminder preference toggle (preference only, no notification plugin), versioned JSON export/import with strict schema and foreign-key validation, clear-all confirmation, and bundled licences screen.
- **Brew Lab (dialling-in workbench)**: A sixth Lab tab groups expansion modules that all start empty and work on your own data.
  - **Extraction & yield**: Refractometer TDS entry with live extraction-yield math (EY = TDS × yield ÷ dose), zone classification with dial-in advice, an animated brew-control chart (ideal box + ratio diagonals, espresso readings ringed), and saved reading history with average EY / ideal-box share.
  - **Grinder settings log**: Track dial-in settings (plain numbers or `rotations+clicks` notation) linked to beans, methods, and equipment with dialed-in flags, half-star ratings, trend detection (finer/coarser/steady), average rating bars by setting bucket, per-bean best settings, history recommendations, and quick toggle/delete controls.
  - **Water recipes & mineral calculator**: Compute GH, KH, estimated TDS, Ca:Mg ratio, and ion breakdown live from six brewing salts (Epsom, gypsum, baking soda, CaCl2·2H2O, MgCl2·6H2O, KHCO3) with classification advice vs SCA-ish targets, reference profile chips (copy only), batch scaling, water blending math, and saved recipe CRUD.
- **Guided brew timer**: Build a step sequence (bloom, pours, drawdown) with durations, water targets, instructions, and method linking; run it step-by-step with an animated countdown ring, pause/restart, and lap splits saved into a session history with fastest/average/slowest split stats.
- **Tasting wheel & palate trends**: Log flavour notes from a static reference lexicon (9 categories, ~6 descriptors each, intensity 0–5, linked bean), view an animated category wheel and share bars, and track palate trends (top descriptors, recent-vs-earlier shifts, and descriptors associated with high-rated brews).
- **Freshness & storage**: Per-bean degassing curve and peak-window status driven by effective age — frozen days are discounted, so a bag frozen at peak stays near peak after thawing. Freeze/thaw/opened/vacuum-seal events log with optional portion grams.
- **Reorder forecast**: Learns grams-per-day pace per bean from the last 60 days of doses (recency-weighted), then shows days left, reorder-by dates with delivery lead time, suggested order sizes, and a low-stock threshold slider persisted in preferences.
- **Cost per cup**: Dose × price-per-gram analytics split by bean, method, and month, with stock value, 30-day spend projection, cheapest/priciest beans, and honest exclusion of unpriced brews.
- **Recipe versions & A/B experiments**: Snapshot a recipe before tweaking it and see field-by-field diffs (dose, ratio, temp, grind, time) between versions; record A/B experiments with one changed variable, hypothesis, per-variant ratings, and an automatic verdict.
- **Maintenance & descale**: Recurring care schedules per equipment (descale, backflush, burr check, filter change...) with overdue/due-soon states, one-tap completion that reschedules, snooze/pause, and water-hardness descale interval hints.
- **Wishlist & roasters**: Prioritized café/beans/gear wishlist with kind filters, estimated spend, and done/reopen, plus a searchable roaster directory with ratings and visited marks.
- **Reminder digest**: One daily summary composing overdue maintenance, reorder/low-stock alerts, peak-window freshness nudges, and the top wishlist wish — with persisted enable/hour/alert-window preferences, a notification-style preview, and a home-dashboard summary card.
- **Export & backups**: Copyable CSV for beans, brews, and lab records; versioned full JSON backup (core + every Lab table) with FNV checksum; in-app snapshots that verify checksum before restore and survive as rollback points.
- **Deep stats**: Rating correlations vs ratio, water temperature, grind, brew time, dose, and yield (Pearson + Spearman, strongest first), animated scatter plots with trend lines, tercile rating means, and honest small-sample/correlation-vs-causation notes. Linked from Stats.
- **Filters, photos & accessibility**: Saved beans/brews filter presets with live match counts; a photo timeline merging bean bag and brew photos by month; and an accessibility surface with live text-scale/reduced-motion status, WCAG contrast pairs for the locked palette, and semantics/touch-target rules.
- **Animations throughout**: Animated cup/steam splash, 3-step onboarding with parallax art and morphing indicators, shared-axis page transitions, staggered card entrances, press-scale feedback, spring star ratings, animated ratio/counter tweens, freshness ring sweep, and animated CustomPainter charts (respecting reduced-motion preferences).

## Architecture & Stack

- **Flutter** 3.50.4 / **Dart** 3.14.4 (`material_ui` ^1.1.0)
- **Persistence**: Drift ^2.22.0 + `sqlite3_flutter_libs` (schema v2: core tables + 15 Lab tables, in-place migration, foreign keys via `PRAGMA foreign_keys = ON`, indexed columns, atomic transactions)
- **Media**: `image_picker` ^1.1.2 (graceful fallback when no photo exists)
- **Layers**:
  - `lib/domain/{models,logic}` — immutable records, freshness, units, validators, query engine, stats calculator, strict JSON backup serializer
  - `lib/data` — Drift database schema, generated code, transactional repository
  - `lib/state` — reactive `BrewLogController` + `BrewLogScope`
  - `lib/theme` — locked palette (`BrewColors`) and Material 3 theme (`BrewTheme`)
  - `lib/widgets` — Phosphor icon shim, animated primitives, hand-painted charts/illustrations, badges, reusable cards
  - `lib/screens` — core screens (splash, onboarding, shell, home, beans, brews, methods/equipment, recipes, stats, settings, licences) plus `lib/screens/lab/` Brew Lab hub and 15 module screens
  - `docs/` — user guide, architecture, expansion design, design document

## Design Summary

- **Palette**: Espresso `#2B1B12`, Caramel `#C07A3E` (fills/rings/charts only), Caramel Deep `#8A4F1D` (text), Latte `#E9DCC8`, Cream `#F7EFE3`, Ink `#2E211A`, Sage `#6B7F59` (fills/rings), Sage Deep `#4A5C3B` (text), Berry `#8E3B46`.
- **Typography**: Bundled **Lora** (display/headlines) and **Work Sans** (body/UI).
- **Icons**: Bundled **Phosphor** TTFs (Regular/Bold/Fill/Duotone) via a local Flutter 3.50-compatible shim (`lib/widgets/phosphor_shim.dart`). Zero Material `Icons.` usages; no `cupertino_icons`.
- **Illustrations**: Hand-painted with Flutter `CustomPainter` in the locked palette.

## Build & Verify

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test -j 1
```

Release APKs are built via GitHub Actions (`.github/workflows/release-apk.yml`) using Temurin JDK 21 and Flutter 3.50.4.

## Licences

- **Lora** — SIL Open Font License 1.1 (`assets/licenses/OFL_Lora.txt`)
- **Work Sans** — SIL Open Font License 1.1 (`assets/licenses/OFL_WorkSans.txt`)
- **Phosphor Icons** — MIT License (`assets/licenses/LICENSE_Phosphor.txt`)
