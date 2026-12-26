# BrewLog — Design Document

Dec 26 daily app (coffee brewing tracker). Design workflow run before build,
per Numaan's 2026-12-24 workflow: reference study → palette/type lock →
Material 3 component structure → Stitch prompts → asset layer →
animations-everywhere review.

## 1. Reference research (reference, never copy)

Coordinator research notes, cited honestly:

- **Mobbin** coffee/brewing-tracker flows are largely Pro/login-gated; no
  personal Mobbin sign-in is available on this VPS, so full flows could not
  be studied. Public material shows bean-inventory cards, brew-log forms
  with dose/yield/ratio fields, and rating/tasting-note patterns.
- **Refero** public screens show card/tile layouts, tab bars, bottom sheets,
  filter chips, and stats/chart patterns common to tracking apps.
- **Stitch** needs Numaan's personal Google sign-in, which is not available
  headlessly. Screens were therefore **not** generated in Stitch; complete
  master + per-screen prompts are in `STITCH_PROMPT.md` for generation later.
  No generated screens are claimed.

Abstract patterns adopted (not copied layouts):

1. Bean inventory first, with freshness/remaining-grams at a glance.
2. Fast brew logging: method + bean pickers, dose/yield with auto ratio.
3. Stats as animated charts (brews per method, ratings, consumption).
4. Empty states with exactly one clear call to action.
5. Bottom navigation (Material 3 NavigationBar + FAB), bottom sheets for
   quick actions (sort, favourite, repeat brew).

## 2. Palette (locked, contrast computed)

WCAG relative-luminance contrast computed 2026-12-26 against Cream/Latte.

| Token | Hex | On Cream #F7EFE3 | On Latte #E9DCC8 | Role |
|---|---|---|---|---|
| Espresso | `#2B1B12` | 14.52:1 | 12.25:1 | Primary, headers, dark surfaces |
| Caramel | `#C07A3E` | 3.02:1 | 2.55:1 | Accent fills, large graphics, rings ONLY — never small text (4.81:1 on Espresso) |
| Caramel Deep (derived) | `#8A4F1D` | 5.72:1 | 4.83:1 | Caramel-family text/links/buttons (white on it: 6.53:1) |
| Latte | `#E9DCC8` | — | — | Card/section surfaces (Ink on Latte 11.52:1) |
| Cream | `#F7EFE3` | — | — | App background (Ink on Cream 13.65:1) |
| Ink | `#2E211A` | 13.65:1 | 11.52:1 | Body text |
| Sage | `#6B7F59` | 3.83:1 | 3.23:1 | Success/fresh fills/icons, large text; small text uses Sage Deep |
| Sage Deep (derived) | `#4A5C3B` | 6.38:1 | 5.38:1 | Small success/fresh text |
| Berry | `#8E3B46` | 6.43:1 | 5.42:1 | Danger/stale/rating accent text and fills (white on Berry 7.33:1) |

Rules: Caramel/Sage are restricted to fills, icons ≥20dp, rings, charts and
large display type. Small text uses Ink, Espresso, Caramel Deep, Sage Deep
or Berry. Dark theme: Espresso-tinted surfaces, Cream text, Caramel accents
(pass on Espresso for large/UI elements).

## 3. Typography (locked, OFL, bundled)

- Display: **Lora** (Google Fonts, SIL OFL 1.1) — variable TTF bundled at
  `assets/fonts/Lora.ttf`, licence `assets/licenses/OFL_Lora.txt`.
  Downloaded from the google/fonts repository 2026-12-26.
- Body/UI: **Work Sans** (Google Fonts, SIL OFL 1.1) — variable TTF bundled
  at `assets/fonts/WorkSans.ttf`, licence `assets/licenses/OFL_WorkSans.txt`.
- Both licences permit redistribution in this public repository. No Fontshare
  fonts are bundled (redistribution terms are less clear for public repos).

Scale: display 32/40 Lora 700, headline 24/32 Lora 600, title 18/24 Work
Sans 600, body 15/22 Work Sans 400, label 12/16 Work Sans 600 uppercase-ish
tracking for eyebrows.

## 4. Component structure (Material 3 / Untitled UI mapping)

- `NavigationBar` (M3) with Phosphor icons, animated indicator; FAB for
  "Log brew".
- Cards: Latte/Cream surfaces, 20dp radius, 1dp Espresso-8% outline, soft
  shadow — Untitled UI-style stat tiles with eyebrow label + animated counter.
- Chips: method/roast/flavour filter chips, selected = Espresso fill/Cream text.
- Bottom sheets (M3 modal) for sort options, repeat-brew, favourite actions.
- Segmented buttons for theme/units; switches for notification preference.
- List rows: leading Phosphor glyph in Caramel/Latte disc, title, subtitle,
  trailing rating/freshness badge (Berry/Sage Deep/Caramel Deep).
- Charts: hand-painted CustomPainter brews-per-method bars, rating trend,
  consumption bars (animated), no chart package.

## 5. Screens

1. **Splash** — cup/steam mark draws/scales in, wordmark letters stagger,
   auto-advance.
2. **Onboarding (3)** — (a) track your beans, (b) dial in every brew,
   (c) taste, rate, repeat; progressive cards, page indicator, Skip/Get started.
3. **Home dashboard** — greeting, animated counters (beans in stock, brews
   this week, avg rating, grams remaining), recent brews, freshness alerts,
   brews-per-method chart, empty state CTA "Add your first beans".
4. **Beans inventory** — search, roast/freshness filter chips, sort menu,
   staggered bean cards with remaining-grams bar + freshness badge,
   archived/finished toggle, empty states per filter.
5. **Bean detail** — header, freshness ring, stat tiles (days since roast,
   remaining, brews made, avg rating), brew history with this bean,
   edit/finish/archive/delete.
6. **Brews log** — search/filter by method/bean/rating, sort, staggered
   brew cards (ratio, dose→yield, rating stars, flavour tags), tap to detail,
   repeat-brew action, empty state CTA "Log your first brew".
7. **Log/edit brew** — validated form: bean picker, method picker
   (user-created methods; suggested names in UI copy only), dose, yield,
   water temp, grind, brew time, auto-calculated ratio, rating, tasting
   notes, flavour tags; inline errors; deducts dose from bean remaining.
8. **Methods & equipment** — user-created brew methods CRUD, equipment list
   CRUD (grinder, kettle, brewer, scale…), counts per method.
9. **Recipes/favourites** — favourite brews/recipes list, save from brew,
   brew-from-recipe prefill, delete.
10. **Stats** — brews per method, avg rating by method/bean, consumption
    over time, animated charts, streaks.
11. **Settings** — theme (system/light/dark), units (g/oz, °C/°F),
    notifications preference, JSON export/import with validation,
    clear-all with confirm.
12. **Licences** — bundled font/icon licences, app version.

## 6. Animations-everywhere checklist (per screen)

- Transitions: shared-axis / fade-through page transitions, hero bean icon.
- Staggered entrances: lists/cards fade+rise with index-based delay.
- Micro-interactions: rating star fill spring, button press scale,
  chip selection spring, FAB icon rotation, ratio counter tween on form.
- Animated counters on dashboard; animated freshness ring sweep on bean
  detail; animated bar/line charts (methods, ratings, consumption).
- Splash steam draw-in; onboarding parallax illustration + indicator morph.
- Respect reduced-motion where practical via duration scaling.

## 7. Assets & licences

- Icons: **Phosphor only** (MIT), TTFs bundled in `assets/fonts/`
  (Regular/Bold/Fill/Duotone), licence `assets/licenses/LICENSE_Phosphor.txt`,
  via a local shim (phosphor_flutter is incompatible with Flutter 3.50).
  Material Icons usage in `lib/` must be 0; no cupertino_icons.
- Illustrations/motion: no unDraw/ManyPixels/Lottie/Rive assets are bundled
  in v1.0.0 — empty-state/onboarding art is hand-painted CustomPainter in
  the locked palette, so there is nothing licence-unclear to redistribute.
  This is stated plainly rather than faking an asset layer.
- Fonts: Lora + Work Sans OFL as above.
- No seeded data: brew methods are user-created rows; suggested method
  names (espresso, pour over, French press, AeroPress, moka, cold brew)
  may appear only as UI hint/suggestion copy, never as seeded DB rows.

## 8. Brew Lab expansion (schema v2)

A sixth **Lab** tab hosts the dialling-in workbench, grouped as
**Dial in** (extraction & yield, grinder settings, water recipes,
guided timer, versions & experiments), **Taste & beans** (tasting
wheel, freshness & storage, wishlist & roasters), **Plan & care**
(reorder forecast, maintenance & descale, reminder digest), and
**Insights & data** (cost per cup, deep stats, export & backups,
filters & photos, accessibility).

Design rules carried over unchanged: locked palette with Caramel/Sage
restricted to fills/rings/charts, Lora + Work Sans, Phosphor only,
staggered entrances, animated counters/bars/charts (brew-control chart,
tasting wheel, scatter plots), honest empty states with one clear next
step, loading/error states as text, semantics labels on charts/tiles/
hub cards, and reduced-motion respect. Every module starts empty and
works on the user's own beans, brews, recipes, and equipment; static
reference material (flavour lexicon, water presets, extraction ideal
box) is copy only, never seeded rows. Lab insights also surface on
bean detail, brew detail, home (digest card), stats (deep-stats link),
and settings (digest/export/accessibility links). Full module design:
`docs/EXPANSION.md`; user-facing walkthrough: `docs/USER_GUIDE.md`.
