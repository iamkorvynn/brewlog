# BrewLog v1.0.0

First public release of **BrewLog**, an offline-first coffee brewing tracker built with Flutter, Material 3, and Drift/SQLite.

## Highlights

- **Empty by design**: Zero demo, seed, or sample data. Brew methods are user-created rows (suggested names appear only as UI hints).
- **Bean inventory & freshness**: Full bag CRUD, finish/archive states, optional bag photo with graceful fallback, and automatic roast-date freshness bands (Resting 0–3d, Peak 4–21d, Fading 22–35d, Stale 36+d).
- **Brew session logging**: Live animated `1:X` ratio readout, dose/yield, water temp, grind setting, brew time, half-star rating, flavour tags, tasting notes, and transactional bean inventory deduction/restoration on log, edit, bean swap, and delete.
- **Recipes & favourites**: Save favourite brews as reusable recipes and brew directly from saved recipes.
- **Standalone equipment catalog**: Track grinders, kettles, brewers, scales, and accessories.
- **Stats & animated charts**: Brews per method, average rating overall / by method / by bean, weekly and monthly consumption charts, brew streaks, and top flavour tags.
- **Search, filter & sort**: Complete filtering and sorting for both beans and brews.
- **Settings & strict JSON backup**: System/light/dark themes, `g`/`oz` and `°C`/`°F` unit conversions, local reminder preference switch, schema-validated JSON export/import, clear-all confirmation, and bundled open-source licences screen.
- **Typography & icons**: Bundled Lora & Work Sans (SIL OFL 1.1) and Phosphor Icons (MIT) via local Flutter 3.50-compatible shim, with hand-painted CustomPainter charts and illustrations.
- **Brew Lab (schema v2, sixth tab)**: Extraction/yield calculator with TDS entry and animated brew-control chart; grinder settings log with best-setting recommendations; water mineral calculator (GH/KH/TDS, presets, scaling, blending); guided brew timer with lap splits; tasting wheel/flavour lexicon with palate trends; freshness/degassing tracker with freeze/thaw effective-age model; consumption-based reorder forecasting; cost-per-cup analytics; recipe versioning with diffs and A/B experiment notes; maintenance/descale schedules; café/beans wishlist and roaster directory; reminder digest with home summary; CSV export plus checksummed full-backup snapshots; deep rating correlations with scatter plots; saved filters, photo timeline, and an accessibility surface. Integrated into bean/brew detail, Home, Stats, and Settings, with hub search and live badges.

## Verification

- `flutter analyze`: No issues found
- `flutter test -j 1`: 449 tests passing (GitHub Actions, JDK 21)
- Commits: 194 genuine conventional commits
- Material `Icons.` usages in `lib/`: 0 (Phosphor only); demo/seed/sample data: none — the app starts empty
- Release APK: built automatically via `.github/workflows/release-apk.yml` (JDK 21 Temurin, Flutter 3.50.4)
