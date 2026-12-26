# BrewLog user guide

BrewLog is an offline-first coffee journal. Everything lives in a local
SQLite database on your phone; nothing is uploaded, and the app starts
completely empty — every bean, brew, and Lab record is yours.

## Core journal

- **Beans** — add bags with roaster, origin, roast date/level, size,
  remaining grams, price, notes, and a photo. Freshness bands are
  automatic: Resting (0–3d), Peak (4–21d), Fading (22–35d), Stale (36d+).
- **Brews** — log dose, yield (live 1:X ratio), water temperature, grind,
  brew time, half-star rating, tasting notes, and flavour tags. Logging
  deducts the dose from the bag; editing and deleting reconcile it.
- **Methods & equipment** — your own brew methods (nothing pre-seeded)
  and a standalone gear list. Deleting a method keeps brew history.
- **Recipes** — save a brew as a reusable recipe and brew from it.
- **Stats** — brews per method, rating averages, consumption, streaks.
- **Settings** — theme, g/oz and °C/°F units, JSON export/import,
  clear-all (backup snapshots survive as a rollback path), licences.

## Brew Lab — Dial in

- **Extraction & yield** — enter dose, beverage yield, and refractometer
  TDS. Extraction yield (TDS × yield ÷ dose) is plotted on the
  brew-control chart with the 18–22% / 1.15–1.45% ideal box and ratio
  diagonals; espresso readings ring at the top edge. Save readings
  against a bean and watch average EY and ideal-box share.
- **Grinder settings** — log the setting per bean/method/grinder, mark
  dialed-in, rate the cup. BrewLog finds your best setting per bean,
  shows finer/coarser trends, and recommends a starting point.
- **Water recipes** — grams of Epsom, gypsum, baking soda, calcium /
  magnesium chloride, and potassium bicarbonate per batch become GH, KH,
  and estimated TDS with classification, target-profile presets, scaling
  to any volume, and blending math.
- **Guided brew timer** — build bloom/pour/drawdown steps with water
  targets, run them step-by-step with a countdown ring, press Lap at
  each pour, and save split history.
- **Versions & experiments** — snapshot a recipe before tweaking it;
  diffs show exactly what changed. A/B experiments change one variable,
  rate both variants, and record the verdict.

## Brew Lab — Taste & beans

- **Tasting wheel** — tag flavours from a reference lexicon (fruity,
  floral, sweet, nutty, cocoa, spice, roasted, sour/green) with
  intensity. The wheel and palate trends show what you taste most and
  which descriptors ride along with your highest-rated cups.
- **Freshness & storage** — degassing curve and peak window per bag,
  driven by effective age: frozen days barely count, so a bag frozen at
  peak stays near peak after thawing. Log freeze/thaw/opened events with
  portion grams.
- **Wishlist & roasters** — prioritized beans/cafés/gear to try with
  estimated spend, plus a searchable roaster directory with ratings and
  visited marks.

## Brew Lab — Plan & care

- **Reorder forecast** — learns grams-per-day pace from your last 60
  days of doses (recency-weighted) and shows days left, reorder-by
  dates with delivery lead time, and suggested order sizes.
- **Maintenance & descale** — recurring care tasks per machine/grinder
  with overdue/due-soon states; marking done reschedules automatically.
  Descale hints scale with water hardness.
- **Reminder digest** — one daily summary of overdue care, reorder and
  low-stock alerts, peak-window nudges, and your top wishlist wish.
  Set the hour and alert windows in the digest screen or Settings; a
  summary card also appears on Home. (Preference + preview only — no
  notification plugin is bundled.)

## Brew Lab — Insights & data

- **Cost per cup** — dose × price-per-gram split by bean, method, and
  month, with stock value and a 30-day spend projection. Unpriced brews
  are excluded honestly, never averaged in as zero.
- **Deep stats** — rating correlations vs ratio, temperature, grind,
  brew time, dose, and yield (Pearson + Spearman), scatter plots with
  trend lines, and tercile means. Correlation is not causation; small
  samples are flagged.
- **Export & backups** — copyable CSV for beans, brews, and lab
  records; a versioned full JSON backup (core + every Lab table) with
  checksum; in-app snapshots that verify checksum before restore.
- **Filters & photos** — saved beans/brews filter presets with live
  match counts, and a photo timeline merging bag and brew photos.
- **Accessibility** — live text-scale and reduced-motion status, WCAG
  contrast pairs for the locked palette, and the semantics rules.

## Tips

- Rate every cup, even roughly — grinder recommendations, palate
  trends, and deep stats all feed on ratings.
- Snapshot a recipe before a big tweak, and snapshot a backup before
  clear-all or a phone switch.
- Freeze at peak in single doses; log the thaw so effective age stays
  honest.
- Change one variable at a time and write the experiment down.
