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
  IntColumn get beanId => integer()
      .nullable()
      .references(CoffeeBeans, #id, onDelete: KeyAction.setNull)();
  IntColumn get methodId => integer()
      .nullable()
      .references(BrewMethods, #id, onDelete: KeyAction.setNull)();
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
  IntColumn get methodId => integer()
      .nullable()
      .references(BrewMethods, #id, onDelete: KeyAction.setNull)();
  RealColumn get doseGrams => real()();
  RealColumn get yieldGrams => real()();
  RealColumn get waterTempC => real().nullable()();
  TextColumn get grindSetting => text().nullable()();
  IntColumn get brewTimeSeconds => integer().nullable()();
  TextColumn get notes => text().nullable()();
  IntColumn get sourceBrewId => integer()
      .nullable()
      .references(BrewSessions, #id, onDelete: KeyAction.setNull)();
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

  @override
  Set<Column<Object>> get primaryKey => {id};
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
  int get schemaVersion => 1;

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
