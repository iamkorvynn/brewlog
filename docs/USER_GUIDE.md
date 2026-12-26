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
