# BrewLog — Stitch Prompts

Stitch generation needs Numaan's personal Google sign-in, which is not
available on this VPS. These prompts are complete and ready to paste into
Stitch; no screens were generated and none are claimed. Palette/type/flow
are locked in DESIGN.md.

## Master prompt

Design a Material 3 Android app "BrewLog", an offline-first coffee brewing
tracker. Palette: Espresso #2B1B12 primary, Caramel #C07A3E accent fills
only (Caramel Deep #8A4F1D for small text), Latte #E9DCC8 card surfaces,
Cream #F7EFE3 background, Ink #2E211A body text, Sage Deep #4A5C3B
fresh/success text, Berry #8E3B46 stale/rating accent. Typography: Lora
for display/headlines, Work Sans for body/UI. Phosphor icons only. 20dp
card radius, soft shadows, eyebrow stat labels, animated counters and
charts, staggered list entrances, bottom NavigationBar + FAB, modal bottom
sheets for quick actions. The app starts empty — show honest empty states
with one clear CTA, never demo data.

## Per-screen prompts

1. Splash: Cream background, Espresso cup mark with Caramel steam drawing
   in, "BrewLog" wordmark in Lora 700 with staggered letters.
2. Onboarding (3 cards): (a) "Track your beans" inventory, (b) "Dial in
   every brew" dose/yield/ratio, (c) "Taste, rate, repeat" stars/notes;
   page indicator morph, Skip + Get started.
3. Home dashboard: greeting, four animated counter tiles (Beans in stock,
   Brews this week, Avg rating, Grams remaining), recent brews, freshness
   alerts, brews-per-method animated bar chart in Caramel/Espresso/Sage.
4. Beans inventory: search, roast/freshness filter chips (selected
   Espresso/Cream), sort button, staggered bean cards with remaining-grams
   progress bar and freshness badge, finished toggle; empty states.
5. Bean detail: header, freshness ring (animated sweep, Sage→Berry as beans
   stale), stat tiles (days since roast, remaining, brews, avg rating),
   brew history, edit/finish actions.
6. Brews log: method/bean/rating filters, sort, staggered brew cards with
   dose→yield, ratio badge, star rating, flavour tag chips, repeat action.
7. Log brew form: bean + method pickers, dose/yield with live ratio
   counter, water temp, grind, brew time, star rating, tasting notes,
   flavour tags; inline errors in Berry; sticky save button.
8. Methods & equipment: user-created method cards with brew counts,
   equipment list, add/edit sheets, empty states (suggested names as hints).
9. Recipes/favourites: favourite recipe cards, brew-from-recipe CTA.
10. Stats: brews per method bars, avg rating by method, consumption chart,
    streak tiles, all animated.
11. Settings: theme segmented control, units (g/oz, °C/°F), notifications
    switch, export/import JSON, clear-all (Berry), licences, about/version.
12. Licences: bundled OFL/MIT licence texts, app version footer.

## Brew Lab screens (addendum)

Generate in the same locked palette/type: Lab hub (grouped module cards
with search), extraction brew-control chart, grinder dial-in log, water
mineral calculator, guided timer countdown, tasting wheel, storage
freshness cards, reorder forecast, cost analytics, recipe version diffs,
maintenance schedule, wishlist/roasters, reminder digest, deep-stats
scatter plots, export/backup snapshots, saved filters/photo timeline,
and accessibility contrast pairs. Phosphor icons only; empty states
with one clear call to action; no demo data in any screen.
