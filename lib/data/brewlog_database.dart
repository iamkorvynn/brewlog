import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'brewlog_database.g.dart';

/// Coffee beans inventory table. Starts completely empty.
@TableIndex(name: 'idx_beans_name', columns: {#name})
@TableIndex(name: 'idx_beans_roast_level', columns: {#roastLevel})
@TableIndex(name: 'idx_beans_roast_date', columns: {#roastDate})
@TableIndex(name: 'idx_beans_status', columns: {#isFinished, #isArchived})
class CoffeeBeans extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  TextColumn get roaster => text().nullable()();
  TextColumn get origin => text().nullable()();
  DateTimeColumn get roastDate => dateTime().nullable()();
  TextColumn get roastLevel => text().withDefault(const Constant('medium'))();
  RealColumn get bagSizeGrams => real()();
  RealColumn get remainingGrams => real()();
  RealColumn get price => real().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get photoPath => text().nullable()();
  BoolColumn get isFinished => boolean().withDefault(const Constant(false))();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// User-created brew methods table. Starts completely empty — never seeded.
@TableIndex(name: 'idx_methods_name', columns: {#name})
class BrewMethods extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 60)();
  TextColumn get notes => text().nullable()();
  RealColumn get defaultRatio => real().nullable()();
  RealColumn get defaultTempC => real().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Brew sessions log table.
///
/// Deleting a bean or method sets the foreign key to NULL so tasting history
/// and brew statistics are preserved.
@TableIndex(name: 'idx_brews_bean_id', columns: {#beanId})
@TableIndex(name: 'idx_brews_method_id', columns: {#methodId})
@TableIndex(name: 'idx_brews_brewed_at', columns: {#brewedAt})
@TableIndex(name: 'idx_brews_rating', columns: {#rating})
@TableIndex(name: 'idx_brews_favourite', columns: {#isFavourite})
class BrewSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get beanId => integer().nullable().references(
    CoffeeBeans,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get methodId => integer().nullable().references(
    BrewMethods,
    #id,
    onDelete: KeyAction.setNull,
  )();
  DateTimeColumn get brewedAt => dateTime()();
  RealColumn get doseGrams => real()();
  RealColumn get yieldGrams => real()();
  RealColumn get waterTempC => real().nullable()();
  TextColumn get grindSetting => text().nullable()();
  IntColumn get brewTimeSeconds => integer().nullable()();
  RealColumn get rating => real().nullable()();
  TextColumn get tastingNotes => text().nullable()();

  /// JSON-encoded array of user-entered flavour tag strings.
  TextColumn get flavourTagsJson => text().withDefault(const Constant('[]'))();
  BoolColumn get isFavourite => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Saved favourite recipes with reusable brew parameters.
@TableIndex(name: 'idx_recipes_name', columns: {#name})
@TableIndex(name: 'idx_recipes_method_id', columns: {#methodId})
@TableIndex(name: 'idx_recipes_source_brew_id', columns: {#sourceBrewId})
class BrewRecipes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  IntColumn get methodId => integer().nullable().references(
    BrewMethods,
    #id,
    onDelete: KeyAction.setNull,
  )();
  RealColumn get doseGrams => real()();
  RealColumn get yieldGrams => real()();
  RealColumn get waterTempC => real().nullable()();
  TextColumn get grindSetting => text().nullable()();
  IntColumn get brewTimeSeconds => integer().nullable()();
  TextColumn get notes => text().nullable()();
  IntColumn get sourceBrewId => integer().nullable().references(
    BrewSessions,
    #id,
    onDelete: KeyAction.setNull,
  )();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Standalone equipment inventory table (decoupled from brew sessions).
@TableIndex(name: 'idx_equipment_type', columns: {#type})
@TableIndex(name: 'idx_equipment_name', columns: {#name})
class EquipmentItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  TextColumn get type => text().withDefault(const Constant('other'))();
  TextColumn get brandModel => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Singleton user preferences row (`id = 1`).
class AppSettings extends Table {
  IntColumn get id => integer()();
  TextColumn get themePref => text().withDefault(const Constant('system'))();
  TextColumn get weightUnit => text().withDefault(const Constant('g'))();
  TextColumn get tempUnit => text().withDefault(const Constant('C'))();
  BoolColumn get notificationsEnabled =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get onboardingCompleted =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get digestEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get digestHour => integer().withDefault(const Constant(8))();
  RealColumn get lowStockThresholdGrams =>
      real().withDefault(const Constant(60.0))();
  IntColumn get freshnessAlertDays =>
      integer().withDefault(const Constant(7))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Refractometer TDS reading for a brew, used for extraction-yield math. Starts empty; never seeded.
class ExtractionReadings extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get brewId => integer().nullable().references(
    BrewSessions,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get beanId => integer().nullable().references(
    CoffeeBeans,
    #id,
    onDelete: KeyAction.setNull,
  )();
  DateTimeColumn get measuredAt => dateTime()();
  RealColumn get doseGrams => real()();
  RealColumn get yieldGrams => real()();
  RealColumn get tdsPercent => real()();
  RealColumn get waterTempC => real().nullable()();
  TextColumn get grindSetting => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// One grinder dial-in observation for a bean/method/equipment combo. Starts empty; never seeded.
class GrinderSettingLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get beanId => integer().nullable().references(
    CoffeeBeans,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get methodId => integer().nullable().references(
    BrewMethods,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get equipmentId => integer().nullable().references(
    EquipmentItems,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get settingLabel => text().withLength(min: 1, max: 120)();
  RealColumn get settingValue => real().nullable()();
  BoolColumn get dialedIn => boolean().withDefault(const Constant(false))();
  RealColumn get rating => real().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get loggedAt => dateTime()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Mineral water recipe: grams of each salt per batch volume. Starts empty; never seeded.
class WaterRecipes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 120)();
  RealColumn get volumeMl => real().withDefault(const Constant(1000.0))();
  RealColumn get epsomGrams => real().withDefault(const Constant(0.0))();
  RealColumn get gypsumGrams => real().withDefault(const Constant(0.0))();
  RealColumn get bakingSodaGrams => real().withDefault(const Constant(0.0))();
  RealColumn get calciumChlorideGrams =>
      real().withDefault(const Constant(0.0))();
  RealColumn get magnesiumChlorideGrams =>
      real().withDefault(const Constant(0.0))();
  RealColumn get potassiumBicarbonateGrams =>
      real().withDefault(const Constant(0.0))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// One step of a user-built guided brew timer sequence. Starts empty; never seeded.
class TimerSteps extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get methodId => integer().nullable().references(
    BrewMethods,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get recipeId => integer().nullable().references(
    BrewRecipes,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get title => text().withLength(min: 1, max: 120)();
  TextColumn get instruction => text().nullable()();
  IntColumn get durationSeconds => integer()();
  RealColumn get targetWaterGrams => real().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Recorded lap split from a guided timer run. Starts empty; never seeded.
class TimerLaps extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get brewId => integer().nullable().references(
    BrewSessions,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get sessionLabel => text().withLength(min: 1, max: 120)();
  TextColumn get stepTitle => text().withLength(min: 1, max: 120)();
  IntColumn get splitSeconds => integer()();
  IntColumn get totalSeconds => integer()();
  DateTimeColumn get recordedAt => dateTime()();
  DateTimeColumn get createdAt => dateTime()();
}

/// One tasted flavour descriptor with intensity, from the lexicon. Starts empty; never seeded.
class FlavourEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get brewId => integer().nullable().references(
    BrewSessions,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get beanId => integer().nullable().references(
    CoffeeBeans,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get category => text().withLength(min: 1, max: 120)();
  TextColumn get descriptor => text().withLength(min: 1, max: 120)();
  RealColumn get intensity => real().withDefault(const Constant(3.0))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get tastedAt => dateTime()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Bean storage event: opened, frozen, thawed, degassing note, etc. Starts empty; never seeded.
class StorageEvents extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get beanId =>
      integer().references(CoffeeBeans, #id, onDelete: KeyAction.cascade)();
  TextColumn get eventType => text().withLength(min: 1, max: 120)();
  DateTimeColumn get occurredAt => dateTime()();
  RealColumn get grams => real().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

/// Recurring equipment care task (descale, clean, burr check...). Starts empty; never seeded.
class MaintenanceTasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get equipmentId => integer().nullable().references(
    EquipmentItems,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get title => text().withLength(min: 1, max: 120)();
  TextColumn get taskType => text().withDefault(const Constant('clean'))();
  IntColumn get intervalDays => integer().withDefault(const Constant(30))();
  DateTimeColumn get lastDoneAt => dateTime().nullable()();
  DateTimeColumn get nextDueAt => dateTime()();
  IntColumn get completionCount => integer().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Cafe, beans, or gear the user wants to try or buy. Starts empty; never seeded.
class WishlistItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 120)();
  TextColumn get kind => text()
      .withDefault(const Constant('beans'))
      .withLength(min: 1, max: 120)();
  TextColumn get roaster => text().nullable()();
  TextColumn get location => text().nullable()();
  IntColumn get priority => integer().withDefault(const Constant(3))();
  RealColumn get estimatedPrice => real().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isDone => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Roaster directory entry with visit/rating notes. Starts empty; never seeded.
class RoasterEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 120)();
  TextColumn get location => text().nullable()();
  TextColumn get website => text().nullable()();
  RealColumn get rating => real().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get visited => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Immutable snapshot of a recipe at a version number. Starts empty; never seeded.
class RecipeVersions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get recipeId =>
      integer().references(BrewRecipes, #id, onDelete: KeyAction.cascade)();
  IntColumn get versionNumber => integer()();
  RealColumn get doseGrams => real()();
  RealColumn get yieldGrams => real()();
  RealColumn get waterTempC => real().nullable()();
  TextColumn get grindSetting => text().nullable()();
  IntColumn get brewTimeSeconds => integer().nullable()();
  TextColumn get changeSummary => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

/// A/B brewing experiment with hypothesis and verdict. Starts empty; never seeded.
class ExperimentNotes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 120)();
  IntColumn get recipeId => integer().nullable().references(
    BrewRecipes,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get variable => text().withLength(min: 1, max: 120)();
  TextColumn get hypothesis => text().nullable()();
  TextColumn get variantA => text().withLength(min: 1, max: 120)();
  TextColumn get variantB => text().withLength(min: 1, max: 120)();
  TextColumn get resultNotes => text().nullable()();
  TextColumn get winner => text().nullable()();
  RealColumn get ratingA => real().nullable()();
  RealColumn get ratingB => real().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Named, reusable beans/brews filter preset. Starts empty; never seeded.
class SavedFilters extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 120)();
  TextColumn get scope => text()
      .withDefault(const Constant('brews'))
      .withLength(min: 1, max: 120)();
  TextColumn get queryText => text().nullable()();
  RealColumn get minRating => real().nullable()();
  BoolColumn get favouritesOnly =>
      boolean().withDefault(const Constant(false))();
  TextColumn get roastLevel => text().nullable()();
  TextColumn get freshness => text().nullable()();
  TextColumn get sortOrder => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Photo attached to a brew or bean for the photo timeline. Starts empty; never seeded.
class BrewPhotos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get brewId => integer().nullable().references(
    BrewSessions,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get beanId => integer().nullable().references(
    CoffeeBeans,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get photoPath => text()();
  TextColumn get caption => text().nullable()();
  DateTimeColumn get takenAt => dateTime()();
  DateTimeColumn get createdAt => dateTime()();
}

/// Versioned, checksummed in-app backup payload snapshot. Starts empty; never seeded.
class BackupSnapshots extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get label => text().withLength(min: 1, max: 120)();
  IntColumn get schemaVersion => integer()();
  TextColumn get payloadJson => text()();
  TextColumn get checksum => text()();
  IntColumn get sizeBytes => integer()();
  DateTimeColumn get createdAt => dateTime()();
}

/// Local SQLite database powered by Drift with foreign keys enforced.
@DriftDatabase(
  tables: [
    CoffeeBeans,
    BrewMethods,
    BrewSessions,
    BrewRecipes,
    EquipmentItems,
    AppSettings,
    ExtractionReadings,
    GrinderSettingLogs,
    WaterRecipes,
    TimerSteps,
    TimerLaps,
    FlavourEntries,
    StorageEvents,
    MaintenanceTasks,
    WishlistItems,
    RoasterEntries,
    RecipeVersions,
    ExperimentNotes,
    SavedFilters,
    BrewPhotos,
    BackupSnapshots,
  ],
)
class BrewLogDatabase extends _$BrewLogDatabase {
  BrewLogDatabase(super.e);

  /// Opens an in-memory database suitable for unit and widget tests.
  factory BrewLogDatabase.inMemory() =>
      BrewLogDatabase(NativeDatabase.memory());

  /// Opens the persistent on-device SQLite database file.
  factory BrewLogDatabase.persistent() => BrewLogDatabase(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await into(appSettings).insert(
        AppSettingsCompanion.insert(id: const Value(1)),
        mode: InsertMode.insertOrIgnore,
      );
    },
    onUpgrade: (m, from, to) async {
      // Sequential schema migrations go here.
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON;');
      if (details.wasCreated) {
        await into(appSettings).insert(
          AppSettingsCompanion.insert(id: const Value(1)),
          mode: InsertMode.insertOrIgnore,
        );
      }
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'brewlog.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
