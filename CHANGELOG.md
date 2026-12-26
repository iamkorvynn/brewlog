# Changelog

## 1.0.0 — 2026-12-26

Initial release, expanded same-day with the Brew Lab workbench.

### Core journal
- Beans inventory with freshness bands, remaining-grams tracking, photos.
- Brew logging with live ratio, transactional dose ledger, ratings,
  flavour tags, favourites, repeat brew, save-as-recipe.
- User-created methods and standalone equipment (starts empty).
- Recipes, stats (method/bean ratings, consumption, streaks), search /
  filter / sort, settings with theme/units and strict JSON backup.

### Brew Lab (schema v2, sixth tab)
- Dial in: extraction & yield with TDS entry and brew-control chart;
  grinder settings log with best-setting recommendations; water mineral
  calculator (GH/KH/TDS, presets, scaling, blending); guided brew timer
  with lap splits; recipe versioning with diffs and A/B experiments.
- Taste & beans: tasting wheel / flavour lexicon with palate trends;
  freshness & degassing tracker with freeze/thaw effective-age model;
  café/beans wishlist and roaster directory.
- Plan & care: consumption-based reorder forecasting; maintenance &
  descale schedules; reminder digest with home summary card.
- Insights & data: cost-per-cup analytics; deep rating correlations
  with scatter plots; CSV export and checksummed backup snapshots;
  saved filters and photo timeline; accessibility surface.

### Notes
- Offline-first Drift/SQLite; no seeded data; Phosphor icons only.
- Digest is a preference + on-device preview (no notification plugin).
