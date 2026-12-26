# BrewLog build spec (Antigravity)

Build the complete BrewLog Flutter app in this directory
(~/workspace/daily-apps/BrewLog). Read DESIGN.md and STITCH_PROMPT.md first
and follow them exactly (palette, type, screens, animations-everywhere).

## Already done — do not redo
- Flutter scaffold exists: package brewlog, version 1.0.0+1,
  applicationId com.iamkorvynn.brewlog, Android label BrewLog.
- pubspec.yaml already declares: material_ui ^1.1.0, drift ^2.22.0,
  sqlite3_flutter_libs, path_provider, path, image_picker; dev flutter_lints
  ^6, drift_dev, build_runner. Fonts declared: Lora, WorkSans,
  PhosphorRegular/Bold/Fill/Duotone; assets/licenses/ bundled.
- assets/fonts + assets/licenses already contain the TTFs and licences.
- Git repo initialized on main with initial commits; git identity is
  configured. Check `git log --oneline` before committing.

## Reference implementation (pattern only, different domain)
~/workspace/daily-apps/PawLog and ~/workspace/daily-apps/HomeKeep are shipped
sibling apps with the same stack. Study their structure and reuse patterns:
lib/domain/{models,logic}, lib/data (Drift DB + repository), lib/state
controller, lib/theme, lib/widgets/phosphor_shim.dart (copy/adapt the shim —
phosphor_flutter is incompatible with Flutter 3.50, IconData is final; bundle
pattern already set up), lib/screens, test/{domain,data,widgets}. Do NOT copy
pet/home domain code; write coffee-brewing domain code. You may read those
files freely. Note: widget tests must use tester.runAsync for Drift I/O and
fixed-frame pumps for repeating animations (pumpAndSettle hangs — learned on
HomeKeep; do not repeat that hang).

## Environment
- Before flutter/dart commands: `source ~/workspace/toolchains/env.sh` and
  `export GRADLE_USER_HOME=$HOME/.gradle`.
- Flutter 3.50.4 / Dart 3.14.4. `flutter pub get`, drift codegen via
  `dart run build_runner build --delete-conflicting-outputs`.
- Do NOT run `flutter build apk` (local Gradle daemon socket is blocked on
  this VM; APK ships via GitHub Actions). Verify with analyze + tests only.
- Never print environment variables, credentials, or proxy values.

## Hard rules
- App starts EMPTY. No demo/seed/sample/fake data anywhere in lib/ (tests may
  construct their own fixtures). Brew methods are USER-CREATED rows: suggested
  names (espresso, pour over, French press, AeroPress, moka, cold brew) may
  appear only as UI hint/suggestion copy, never as seeded DB rows. No seeded
  beans/brews/equipment/recipes.
- One icon set: Phosphor via the shim. `Icons.` (Material Icons) usages in
  lib/ must be exactly 0. No cupertino_icons.
- Animations everywhere per DESIGN.md §6: page transitions, staggered
  entrances, micro-interactions, animated counters/ring/charts.
- Genuine conventional commits as each piece lands (feat(domain): ...,
  feat(data): ..., test: ..., docs: ...). Commit often in logical increments;
  never pad, split artificially, or backdate. Leave tree clean at the end
  (commit BUILD_LOG.md too).
- flutter analyze must be clean; flutter test -j 1 must pass with hundreds of
  meaningful tests (domain logic, in-memory Drift DB/repository, widgets).
  No trivial padding tests.

## Features (all required)
1. Coffee beans inventory CRUD + finish/archive + delete: name, roaster,
   origin, roast date, roast level (light/medium/dark/etc. code enum),
   bag size + remaining grams, price, notes, photo (image_picker, stored
   path; graceful no-photo glyph). Freshness window computed from roast
   date (e.g. peak/resting/stale bands — define, document, test).
2. Brew methods: user-created CRUD (name, notes, default ratio/temp
   optional), brew counts; suggested names in UI copy only, no seeded rows.
   Delete handling for methods with brews (block or nullify — pick, document).
3. Brew sessions logging CRUD: bean, method, date/time, dose g, yield g,
   water temp, grind setting (text), brew time seconds, ratio auto-calc
   (yield/dose, displayed 1:X), rating (1–5, halves optional), tasting
   notes, flavour tags (user-entered list). Logging deducts dose from bean
   remaining grams (clamp ≥0); editing/deleting a brew restores/adjusts
   remaining correctly (transactional, tested).
4. Recipes/favourites: save a brew as favourite recipe (name + parameters),
   list, brew-from-recipe prefill, delete; favourite toggle on brews.
5. Equipment list CRUD: name, type (grinder/kettle/brewer/scale/other code
   enum), brand/model, notes; optionally link equipment to brews or keep
   standalone — pick one, document.
6. Stats: brews per method, avg rating overall/by method/by bean,
   consumption (grams per week/month), brew streak, animated charts.
7. Search/filter/sort: beans (text, roast level, freshness, sort by roast
   date/remaining/name), brews (text, method, bean, min rating, sort by
   date/rating/ratio).
8. Home dashboard: animated counters (beans in stock, brews this week,
   avg rating, grams remaining), recent brews, freshness alerts
   (stale/running-low beans), brews-per-method chart.
9. Bean detail: freshness ring, stat tiles, brew history for bean,
   edit/finish/delete. Brew detail: full parameters, repeat, favourite,
   edit/delete.
10. Add/edit forms (bean, method, brew, recipe, equipment) with real
    validation and inline errors.
11. Splash + 3-step onboarding (first run only, persisted flag), empty
    states everywhere with one clear CTA.
12. Settings: theme system/light/dark (persisted), units g/oz + °C/°F
    (persisted, conversions correct), notifications preference toggle
    (persisted preference only — no plugin needed), JSON export/import with
    strict validation and error reporting, clear-all with confirmation,
    licences screen (read bundled licence assets), about/version.
13. Drift/SQLite persistence with foreign keys, indexes, transactions for
    brew log/edit/delete (bean remaining), import/clear. Repository +
    reactive controller pattern like PawLog/HomeKeep.

## Docs to write
- README.md (features, stack, build/run, design summary, licence notes).
- RELEASE_NOTES.md (v1.0.0 notes; leave exact test/commit numbers as
  placeholders "TBD" — coordinator fills verified numbers).
- BUILD_LOG.md (what was built, commands run, analyze/test results you saw).
- .github/workflows/release-apk.yml — copy HomeKeep's workflow pattern:
  JDK 21 temurin (REQUIRED, JDK17 crashes Android lint), Flutter 3.50.4
  pinned, flutter pub get, flutter analyze, flutter test -j 1,
  flutter build apk --release, cp to brewlog-1.0.0.apk, upload-artifact,
  softprops/action-gh-release on v* tags with body_path RELEASE_NOTES.md,
  permissions contents: write, release name "BrewLog v1.0.0".
- .gitignore additions: ANTIGRAVITY_RUN.log and brewlog-1.0.0.apk.

## Finish criteria
- flutter analyze: No issues found.
- flutter test -j 1: all pass, hundreds of tests; report exact count.
- grep: no demo/seed/sample data in lib/, `Icons.` count in lib/ = 0.
- All work committed, clean tree. Final message: summary, test count,
  commit count, any blocker plainly.
