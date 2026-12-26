import 'dart:convert';

import 'package:drift/drift.dart';

import '../domain/logic/backup_serializer.dart';
import '../domain/logic/freshness_calculator.dart';
import '../domain/models/app_preferences.dart';
import '../domain/models/brew_records.dart' as domain;
import '../domain/models/equipment_type.dart';
import '../domain/models/roast_level.dart';
import 'brewlog_database.dart';

/// Input payload for creating or updating a coffee bean bag.
class BeanDraft {
  const BeanDraft({
    required this.name,
    this.roaster,
    this.origin,
    this.roastDate,
    this.roastLevel = RoastLevel.medium,
    required this.bagSizeGrams,
    required this.remainingGrams,
    this.price,
    this.notes,
    this.photoPath,
    this.isFinished = false,
    this.isArchived = false,
  });

  final String name;
  final String? roaster;
  final String? origin;
  final DateTime? roastDate;
  final RoastLevel roastLevel;
  final double bagSizeGrams;
  final double remainingGrams;
  final double? price;
  final String? notes;
  final String? photoPath;
  final bool isFinished;
  final bool isArchived;
}

/// Input payload for creating or updating a user brew method.
class MethodDraft {
  const MethodDraft({
    required this.name,
    this.notes,
    this.defaultRatio,
    this.defaultTempC,
  });

  final String name;
  final String? notes;
  final double? defaultRatio;
  final double? defaultTempC;
}

/// Input payload for creating or updating a brew session.
class BrewDraft {
  const BrewDraft({
    this.beanId,
    this.methodId,
    required this.brewedAt,
    required this.doseGrams,
    required this.yieldGrams,
    this.waterTempC,
    this.grindSetting,
    this.brewTimeSeconds,
    this.rating,
    this.tastingNotes,
    this.flavourTags = const [],
    this.isFavourite = false,
  });

  final int? beanId;
  final int? methodId;
  final DateTime brewedAt;
  final double doseGrams;
  final double yieldGrams;
  final double? waterTempC;
  final String? grindSetting;
  final int? brewTimeSeconds;
  final double? rating;
  final String? tastingNotes;
  final List<String> flavourTags;
  final bool isFavourite;
}

/// Input payload for creating or updating a saved favourite recipe.
class RecipeDraft {
  const RecipeDraft({
    required this.name,
    this.methodId,
    required this.doseGrams,
    required this.yieldGrams,
    this.waterTempC,
    this.grindSetting,
    this.brewTimeSeconds,
    this.notes,
    this.sourceBrewId,
  });

  final String name;
  final int? methodId;
  final double doseGrams;
  final double yieldGrams;
  final double? waterTempC;
  final String? grindSetting;
  final int? brewTimeSeconds;
  final String? notes;
  final int? sourceBrewId;
}

/// Input payload for creating or updating standalone equipment.
class EquipmentDraft {
  const EquipmentDraft({
    required this.name,
    this.type = EquipmentType.other,
    this.brandModel,
    this.notes,
  });

  final String name;
  final EquipmentType type;
  final String? brandModel;
  final String? notes;
}

/// Repository translating between Drift rows and immutable domain models with
/// transactional inventory accounting for brew sessions.
class BrewLogRepository {
  BrewLogRepository(this.db);

  final BrewLogDatabase db;

  Future<void> close() => db.close();

  // ---------------------------------------------------------------------------
  // Beans
  // ---------------------------------------------------------------------------

  Future<List<domain.CoffeeBean>> getAllBeans() async {
    final rows = await (db.select(
      db.coffeeBeans,
    )..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])).get();
    return rows.map(_mapBean).toList();
  }

  Stream<List<domain.CoffeeBean>> watchAllBeans() {
    return (db.select(db.coffeeBeans)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch()
        .map((rows) => rows.map(_mapBean).toList());
  }

  Future<domain.CoffeeBean?> getBeanById(int id) async {
    final row = await (db.select(
      db.coffeeBeans,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : _mapBean(row);
  }

  Future<int> createBean(BeanDraft draft, {DateTime? now}) {
    final ts = now ?? DateTime.now();
    final safeRemaining = draft.remainingGrams
        .clamp(0.0, draft.bagSizeGrams)
        .toDouble();
    return db
        .into(db.coffeeBeans)
        .insert(
          CoffeeBeansCompanion.insert(
            name: draft.name.trim(),
            roaster: Value(_cleanOptional(draft.roaster)),
            origin: Value(_cleanOptional(draft.origin)),
            roastDate: Value(draft.roastDate),
            roastLevel: Value(draft.roastLevel.code),
            bagSizeGrams: draft.bagSizeGrams,
            remainingGrams: safeRemaining,
            price: Value(draft.price),
            notes: Value(_cleanOptional(draft.notes)),
            photoPath: Value(_cleanOptional(draft.photoPath)),
            isFinished: Value(draft.isFinished),
            isArchived: Value(draft.isArchived),
            createdAt: ts,
            updatedAt: ts,
          ),
        );
  }

  Future<void> updateBean(int id, BeanDraft draft, {DateTime? now}) async {
    final ts = now ?? DateTime.now();
    final safeRemaining = draft.remainingGrams
        .clamp(0.0, draft.bagSizeGrams)
        .toDouble();
    await (db.update(db.coffeeBeans)..where((t) => t.id.equals(id))).write(
      CoffeeBeansCompanion(
        name: Value(draft.name.trim()),
        roaster: Value(_cleanOptional(draft.roaster)),
        origin: Value(_cleanOptional(draft.origin)),
        roastDate: Value(draft.roastDate),
        roastLevel: Value(draft.roastLevel.code),
        bagSizeGrams: Value(draft.bagSizeGrams),
        remainingGrams: Value(safeRemaining),
        price: Value(draft.price),
        notes: Value(_cleanOptional(draft.notes)),
        photoPath: Value(_cleanOptional(draft.photoPath)),
        isFinished: Value(draft.isFinished),
        isArchived: Value(draft.isArchived),
        updatedAt: Value(ts),
      ),
    );
  }

  Future<void> setBeanFinished(int id, bool finished, {DateTime? now}) async {
    final ts = now ?? DateTime.now();
    await (db.update(db.coffeeBeans)..where((t) => t.id.equals(id))).write(
      CoffeeBeansCompanion(
        isFinished: Value(finished),
        remainingGrams: finished ? const Value(0.0) : const Value.absent(),
        updatedAt: Value(ts),
      ),
    );
  }

  Future<void> setBeanArchived(int id, bool archived, {DateTime? now}) async {
    final ts = now ?? DateTime.now();
    await (db.update(db.coffeeBeans)..where((t) => t.id.equals(id))).write(
      CoffeeBeansCompanion(isArchived: Value(archived), updatedAt: Value(ts)),
    );
  }

  Future<int> deleteBean(int id) {
    return (db.delete(db.coffeeBeans)..where((t) => t.id.equals(id))).go();
  }

  // ---------------------------------------------------------------------------
  // Methods (user-created only; deleting nullifies brews.methodId)
  // ---------------------------------------------------------------------------

  Future<List<domain.BrewMethod>> getAllMethods() async {
    final rows = await (db.select(
      db.brewMethods,
    )..orderBy([(t) => OrderingTerm.asc(t.name)])).get();
    return rows.map(_mapMethod).toList();
  }

  Stream<List<domain.BrewMethod>> watchAllMethods() {
    return (db.select(db.brewMethods)
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .watch()
        .map((rows) => rows.map(_mapMethod).toList());
  }

  Future<int> createMethod(MethodDraft draft, {DateTime? now}) {
    final ts = now ?? DateTime.now();
    return db
        .into(db.brewMethods)
        .insert(
          BrewMethodsCompanion.insert(
            name: draft.name.trim(),
            notes: Value(_cleanOptional(draft.notes)),
            defaultRatio: Value(draft.defaultRatio),
            defaultTempC: Value(draft.defaultTempC),
            createdAt: ts,
            updatedAt: ts,
          ),
        );
  }

  Future<void> updateMethod(int id, MethodDraft draft, {DateTime? now}) async {
    final ts = now ?? DateTime.now();
    await (db.update(db.brewMethods)..where((t) => t.id.equals(id))).write(
      BrewMethodsCompanion(
        name: Value(draft.name.trim()),
        notes: Value(_cleanOptional(draft.notes)),
        defaultRatio: Value(draft.defaultRatio),
        defaultTempC: Value(draft.defaultTempC),
        updatedAt: Value(ts),
      ),
    );
  }

  Future<int> deleteMethod(int id) {
    return (db.delete(db.brewMethods)..where((t) => t.id.equals(id))).go();
  }

  // ---------------------------------------------------------------------------
  // Brew sessions (transactional remaining-grams accounting)
  // ---------------------------------------------------------------------------

  Future<List<domain.BrewSession>> getAllBrews() async {
    final rows = await (db.select(
      db.brewSessions,
    )..orderBy([(t) => OrderingTerm.desc(t.brewedAt)])).get();
    return rows.map(_mapBrew).toList();
  }

  Stream<List<domain.BrewSession>> watchAllBrews() {
    return (db.select(db.brewSessions)
          ..orderBy([(t) => OrderingTerm.desc(t.brewedAt)]))
        .watch()
        .map((rows) => rows.map(_mapBrew).toList());
  }

  Future<domain.BrewSession?> getBrewById(int id) async {
    final row = await (db.select(
      db.brewSessions,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : _mapBrew(row);
  }

  /// Inserts a brew session and deducts [draft.doseGrams] from the linked
  /// bean's `remainingGrams` (clamped to `>= 0`) in a single transaction.
  Future<int> logBrew(BrewDraft draft, {DateTime? now}) {
    final ts = now ?? DateTime.now();
    return db.transaction(() async {
      final brewId = await db
          .into(db.brewSessions)
          .insert(
            BrewSessionsCompanion.insert(
              beanId: Value(draft.beanId),
              methodId: Value(draft.methodId),
              brewedAt: draft.brewedAt,
              doseGrams: draft.doseGrams,
              yieldGrams: draft.yieldGrams,
              waterTempC: Value(draft.waterTempC),
              grindSetting: Value(_cleanOptional(draft.grindSetting)),
              brewTimeSeconds: Value(draft.brewTimeSeconds),
              rating: Value(draft.rating),
              tastingNotes: Value(_cleanOptional(draft.tastingNotes)),
              flavourTagsJson: Value(jsonEncode(draft.flavourTags)),
              isFavourite: Value(draft.isFavourite),
              createdAt: ts,
              updatedAt: ts,
            ),
          );

      if (draft.beanId != null) {
        await _adjustBeanRemainingTx(draft.beanId!, -draft.doseGrams, now: ts);
      }

      return brewId;
    });
  }

  /// Updates a brew session and reconciles the bean's remaining grams in a
  /// single transaction. Handles both dose edits on the same bean and
  /// switching the brew from one bean to another (or to/from null).
  Future<void> updateBrew(int id, BrewDraft draft, {DateTime? now}) {
    final ts = now ?? DateTime.now();
    return db.transaction(() async {
      final existing = await (db.select(
        db.brewSessions,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (existing == null) return;

      if (existing.beanId == draft.beanId) {
        if (draft.beanId != null) {
          final delta = existing.doseGrams - draft.doseGrams;
          if (delta.abs() > 0.0001) {
            await _adjustBeanRemainingTx(draft.beanId!, delta, now: ts);
          }
        }
      } else {
        if (existing.beanId != null) {
          await _adjustBeanRemainingTx(
            existing.beanId!,
            existing.doseGrams,
            now: ts,
          );
        }
        if (draft.beanId != null) {
          await _adjustBeanRemainingTx(
            draft.beanId!,
            -draft.doseGrams,
            now: ts,
          );
        }
      }

      await (db.update(db.brewSessions)..where((t) => t.id.equals(id))).write(
        BrewSessionsCompanion(
          beanId: Value(draft.beanId),
          methodId: Value(draft.methodId),
          brewedAt: Value(draft.brewedAt),
          doseGrams: Value(draft.doseGrams),
          yieldGrams: Value(draft.yieldGrams),
          waterTempC: Value(draft.waterTempC),
          grindSetting: Value(_cleanOptional(draft.grindSetting)),
          brewTimeSeconds: Value(draft.brewTimeSeconds),
          rating: Value(draft.rating),
          tastingNotes: Value(_cleanOptional(draft.tastingNotes)),
          flavourTagsJson: Value(jsonEncode(draft.flavourTags)),
          isFavourite: Value(draft.isFavourite),
          updatedAt: Value(ts),
        ),
      );
    });
  }

  Future<void> toggleBrewFavourite(
    int id,
    bool isFavourite, {
    DateTime? now,
  }) async {
    final ts = now ?? DateTime.now();
    await (db.update(db.brewSessions)..where((t) => t.id.equals(id))).write(
      BrewSessionsCompanion(
        isFavourite: Value(isFavourite),
        updatedAt: Value(ts),
      ),
    );
  }

  /// Deletes a brew session and restores its `doseGrams` back to the linked
  /// bean's `remainingGrams` (clamped to `[0, bagSizeGrams]`) transactionally.
  Future<int> deleteBrew(int id, {DateTime? now}) {
    final ts = now ?? DateTime.now();
    return db.transaction(() async {
      final existing = await (db.select(
        db.brewSessions,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (existing == null) return 0;

      final deleted = await (db.delete(
        db.brewSessions,
      )..where((t) => t.id.equals(id))).go();

      if (deleted > 0 && existing.beanId != null) {
        await _adjustBeanRemainingTx(
          existing.beanId!,
          existing.doseGrams,
          now: ts,
        );
      }

      return deleted;
    });
  }

  Future<void> _adjustBeanRemainingTx(
    int beanId,
    double deltaGrams, {
    required DateTime now,
  }) async {
    final bean = await (db.select(
      db.coffeeBeans,
    )..where((t) => t.id.equals(beanId))).getSingleOrNull();
    if (bean == null) return;

    final adjusted = FreshnessCalculator.adjustRemaining(
      bean.remainingGrams,
      deltaGrams,
    ).clamp(0.0, bean.bagSizeGrams).toDouble();

    await (db.update(db.coffeeBeans)..where((t) => t.id.equals(beanId))).write(
      CoffeeBeansCompanion(
        remainingGrams: Value(adjusted),
        updatedAt: Value(now),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Recipes
  // ---------------------------------------------------------------------------

  Future<List<domain.BrewRecipe>> getAllRecipes() async {
    final rows = await (db.select(
      db.brewRecipes,
    )..orderBy([(t) => OrderingTerm.asc(t.name)])).get();
    return rows.map(_mapRecipe).toList();
  }

  Stream<List<domain.BrewRecipe>> watchAllRecipes() {
    return (db.select(db.brewRecipes)
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .watch()
        .map((rows) => rows.map(_mapRecipe).toList());
  }

  Future<int> createRecipe(RecipeDraft draft, {DateTime? now}) {
    final ts = now ?? DateTime.now();
    return db
        .into(db.brewRecipes)
        .insert(
          BrewRecipesCompanion.insert(
            name: draft.name.trim(),
            methodId: Value(draft.methodId),
            doseGrams: draft.doseGrams,
            yieldGrams: draft.yieldGrams,
            waterTempC: Value(draft.waterTempC),
            grindSetting: Value(_cleanOptional(draft.grindSetting)),
            brewTimeSeconds: Value(draft.brewTimeSeconds),
            notes: Value(_cleanOptional(draft.notes)),
            sourceBrewId: Value(draft.sourceBrewId),
            createdAt: ts,
            updatedAt: ts,
          ),
        );
  }

  Future<void> updateRecipe(int id, RecipeDraft draft, {DateTime? now}) async {
    final ts = now ?? DateTime.now();
    await (db.update(db.brewRecipes)..where((t) => t.id.equals(id))).write(
      BrewRecipesCompanion(
        name: Value(draft.name.trim()),
        methodId: Value(draft.methodId),
        doseGrams: Value(draft.doseGrams),
        yieldGrams: Value(draft.yieldGrams),
        waterTempC: Value(draft.waterTempC),
        grindSetting: Value(_cleanOptional(draft.grindSetting)),
        brewTimeSeconds: Value(draft.brewTimeSeconds),
        notes: Value(_cleanOptional(draft.notes)),
        sourceBrewId: Value(draft.sourceBrewId),
        updatedAt: Value(ts),
      ),
    );
  }

  Future<int> deleteRecipe(int id) {
    return (db.delete(db.brewRecipes)..where((t) => t.id.equals(id))).go();
  }

  // ---------------------------------------------------------------------------
  // Equipment (standalone CRUD)
  // ---------------------------------------------------------------------------

  Future<List<domain.EquipmentItem>> getAllEquipment() async {
    final rows = await (db.select(
      db.equipmentItems,
    )..orderBy([(t) => OrderingTerm.asc(t.name)])).get();
    return rows.map(_mapEquipment).toList();
  }

  Stream<List<domain.EquipmentItem>> watchAllEquipment() {
    return (db.select(db.equipmentItems)
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .watch()
        .map((rows) => rows.map(_mapEquipment).toList());
  }

  Future<int> createEquipment(EquipmentDraft draft, {DateTime? now}) {
    final ts = now ?? DateTime.now();
    return db
        .into(db.equipmentItems)
        .insert(
          EquipmentItemsCompanion.insert(
            name: draft.name.trim(),
            type: Value(draft.type.code),
            brandModel: Value(_cleanOptional(draft.brandModel)),
            notes: Value(_cleanOptional(draft.notes)),
            createdAt: ts,
            updatedAt: ts,
          ),
        );
  }

  Future<void> updateEquipment(
    int id,
    EquipmentDraft draft, {
    DateTime? now,
  }) async {
    final ts = now ?? DateTime.now();
    await (db.update(db.equipmentItems)..where((t) => t.id.equals(id))).write(
      EquipmentItemsCompanion(
        name: Value(draft.name.trim()),
        type: Value(draft.type.code),
        brandModel: Value(_cleanOptional(draft.brandModel)),
        notes: Value(_cleanOptional(draft.notes)),
        updatedAt: Value(ts),
      ),
    );
  }

  Future<int> deleteEquipment(int id) {
    return (db.delete(db.equipmentItems)..where((t) => t.id.equals(id))).go();
  }

  // ---------------------------------------------------------------------------
  // Preferences
  // ---------------------------------------------------------------------------

  Future<AppPreferences> getPreferences() async {
    final row = await (db.select(
      db.appSettings,
    )..where((t) => t.id.equals(1))).getSingleOrNull();
    if (row == null) return const AppPreferences();
    return _mapPrefs(row);
  }

  Stream<AppPreferences> watchPreferences() {
    return (db.select(db.appSettings)..where((t) => t.id.equals(1)))
        .watchSingleOrNull()
        .map((row) => row == null ? const AppPreferences() : _mapPrefs(row));
  }

  Future<void> savePreferences(AppPreferences prefs) async {
    await db
        .into(db.appSettings)
        .insertOnConflictUpdate(
          AppSettingsCompanion(
            id: const Value(1),
            themePref: Value(prefs.themePref.code),
            weightUnit: Value(prefs.weightUnit.code),
            tempUnit: Value(prefs.tempUnit.code),
            notificationsEnabled: Value(prefs.notificationsEnabled),
            onboardingCompleted: Value(prefs.onboardingCompleted),
            digestEnabled: Value(prefs.digestEnabled),
            digestHour: Value(prefs.digestHour),
            lowStockThresholdGrams: Value(prefs.lowStockThresholdGrams),
            freshnessAlertDays: Value(prefs.freshnessAlertDays),
          ),
        );
  }

  // ---------------------------------------------------------------------------
  // Backup export / import / clear-all (transactional)
  // ---------------------------------------------------------------------------

  Future<domain.BackupPayload> buildBackup({DateTime? now}) async {
    final prefs = await getPreferences();
    final beans = await getAllBeans();
    final methods = await getAllMethods();
    final brews = await getAllBrews();
    final recipes = await getAllRecipes();
    final equipment = await getAllEquipment();
    return domain.BackupPayload(
      schemaVersion: BackupSerializer.currentSchemaVersion,
      exportedAt: now ?? DateTime.now(),
      preferences: prefs,
      beans: beans,
      methods: methods,
      brews: brews,
      recipes: recipes,
      equipment: equipment,
    );
  }

  Future<String> exportJson({DateTime? now}) async {
    final payload = await buildBackup(now: now);
    return BackupSerializer.encode(payload);
  }

  /// Replaces all stored records atomically from a validated backup payload.
  Future<void> importBackup(domain.BackupPayload payload) {
    return db.transaction(() async {
      await _deleteAllRecordsTx();

      for (final method in payload.methods) {
        await db
            .into(db.brewMethods)
            .insert(
              BrewMethodsCompanion.insert(
                id: Value(method.id),
                name: method.name,
                notes: Value(method.notes),
                defaultRatio: Value(method.defaultRatio),
                defaultTempC: Value(method.defaultTempC),
                createdAt: method.createdAt,
                updatedAt: method.updatedAt,
              ),
            );
      }

      for (final bean in payload.beans) {
        await db
            .into(db.coffeeBeans)
            .insert(
              CoffeeBeansCompanion.insert(
                id: Value(bean.id),
                name: bean.name,
                roaster: Value(bean.roaster),
                origin: Value(bean.origin),
                roastDate: Value(bean.roastDate),
                roastLevel: Value(bean.roastLevel.code),
                bagSizeGrams: bean.bagSizeGrams,
                remainingGrams: bean.remainingGrams,
                price: Value(bean.price),
                notes: Value(bean.notes),
                photoPath: Value(bean.photoPath),
                isFinished: Value(bean.isFinished),
                isArchived: Value(bean.isArchived),
                createdAt: bean.createdAt,
                updatedAt: bean.updatedAt,
              ),
            );
      }

      for (final brew in payload.brews) {
        await db
            .into(db.brewSessions)
            .insert(
              BrewSessionsCompanion.insert(
                id: Value(brew.id),
                beanId: Value(brew.beanId),
                methodId: Value(brew.methodId),
                brewedAt: brew.brewedAt,
                doseGrams: brew.doseGrams,
                yieldGrams: brew.yieldGrams,
                waterTempC: Value(brew.waterTempC),
                grindSetting: Value(brew.grindSetting),
                brewTimeSeconds: Value(brew.brewTimeSeconds),
                rating: Value(brew.rating),
                tastingNotes: Value(brew.tastingNotes),
                flavourTagsJson: Value(jsonEncode(brew.flavourTags)),
                isFavourite: Value(brew.isFavourite),
                createdAt: brew.createdAt,
                updatedAt: brew.updatedAt,
              ),
            );
      }

      for (final recipe in payload.recipes) {
        await db
            .into(db.brewRecipes)
            .insert(
              BrewRecipesCompanion.insert(
                id: Value(recipe.id),
                name: recipe.name,
                methodId: Value(recipe.methodId),
                doseGrams: recipe.doseGrams,
                yieldGrams: recipe.yieldGrams,
                waterTempC: Value(recipe.waterTempC),
                grindSetting: Value(recipe.grindSetting),
                brewTimeSeconds: Value(recipe.brewTimeSeconds),
                notes: Value(recipe.notes),
                sourceBrewId: Value(recipe.sourceBrewId),
                createdAt: recipe.createdAt,
                updatedAt: recipe.updatedAt,
              ),
            );
      }

      for (final item in payload.equipment) {
        await db
            .into(db.equipmentItems)
            .insert(
              EquipmentItemsCompanion.insert(
                id: Value(item.id),
                name: item.name,
                type: Value(item.type.code),
                brandModel: Value(item.brandModel),
                notes: Value(item.notes),
                createdAt: item.createdAt,
                updatedAt: item.updatedAt,
              ),
            );
      }

      await db
          .into(db.appSettings)
          .insertOnConflictUpdate(
            AppSettingsCompanion(
              id: const Value(1),
              themePref: Value(payload.preferences.themePref.code),
              weightUnit: Value(payload.preferences.weightUnit.code),
              tempUnit: Value(payload.preferences.tempUnit.code),
              notificationsEnabled: Value(
                payload.preferences.notificationsEnabled,
              ),
              onboardingCompleted: Value(
                payload.preferences.onboardingCompleted,
              ),
              digestEnabled: Value(payload.preferences.digestEnabled),
              digestHour: Value(payload.preferences.digestHour),
              lowStockThresholdGrams: Value(
                payload.preferences.lowStockThresholdGrams,
              ),
              freshnessAlertDays: Value(payload.preferences.freshnessAlertDays),
            ),
          );
    });
  }

  /// Clears all user data rows (beans, methods, brews, recipes, equipment)
  /// atomically while keeping app preferences (theme/units/onboarding).
  Future<void> clearAllData() {
    return db.transaction(_deleteAllRecordsTx);
  }

  Future<void> _deleteAllRecordsTx() async {
    // Backup snapshots intentionally survive clear-all: they are the
    // rollback path if clearing was a mistake.
    await db.delete(db.brewPhotos).go();
    await db.delete(db.savedFilters).go();
    await db.delete(db.experimentNotes).go();
    await db.delete(db.recipeVersions).go();
    await db.delete(db.roasterEntries).go();
    await db.delete(db.wishlistItems).go();
    await db.delete(db.maintenanceTasks).go();
    await db.delete(db.storageEvents).go();
    await db.delete(db.flavourEntries).go();
    await db.delete(db.timerLaps).go();
    await db.delete(db.timerSteps).go();
    await db.delete(db.waterRecipes).go();
    await db.delete(db.grinderSettingLogs).go();
    await db.delete(db.extractionReadings).go();
    await db.delete(db.brewRecipes).go();
    await db.delete(db.brewSessions).go();
    await db.delete(db.coffeeBeans).go();
    await db.delete(db.brewMethods).go();
    await db.delete(db.equipmentItems).go();
  }

  // ---------------------------------------------------------------------------
  // Row mappers
  // ---------------------------------------------------------------------------

  static String? _cleanOptional(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }

  static domain.CoffeeBean _mapBean(CoffeeBean row) => domain.CoffeeBean(
    id: row.id,
    name: row.name,
    roaster: row.roaster,
    origin: row.origin,
    roastDate: row.roastDate,
    roastLevel: RoastLevel.fromCode(row.roastLevel),
    bagSizeGrams: row.bagSizeGrams,
    remainingGrams: row.remainingGrams,
    price: row.price,
    notes: row.notes,
    photoPath: row.photoPath,
    isFinished: row.isFinished,
    isArchived: row.isArchived,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  static domain.BrewMethod _mapMethod(BrewMethod row) => domain.BrewMethod(
    id: row.id,
    name: row.name,
    notes: row.notes,
    defaultRatio: row.defaultRatio,
    defaultTempC: row.defaultTempC,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  static domain.BrewSession _mapBrew(BrewSession row) {
    List<String> tags = const [];
    try {
      final decoded = jsonDecode(row.flavourTagsJson);
      if (decoded is List) {
        tags = decoded.whereType<String>().toList();
      }
    } catch (_) {
      tags = const [];
    }
    return domain.BrewSession(
      id: row.id,
      beanId: row.beanId,
      methodId: row.methodId,
      brewedAt: row.brewedAt,
      doseGrams: row.doseGrams,
      yieldGrams: row.yieldGrams,
      waterTempC: row.waterTempC,
      grindSetting: row.grindSetting,
      brewTimeSeconds: row.brewTimeSeconds,
      rating: row.rating,
      tastingNotes: row.tastingNotes,
      flavourTags: tags,
      isFavourite: row.isFavourite,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  static domain.BrewRecipe _mapRecipe(BrewRecipe row) => domain.BrewRecipe(
    id: row.id,
    name: row.name,
    methodId: row.methodId,
    doseGrams: row.doseGrams,
    yieldGrams: row.yieldGrams,
    waterTempC: row.waterTempC,
    grindSetting: row.grindSetting,
    brewTimeSeconds: row.brewTimeSeconds,
    notes: row.notes,
    sourceBrewId: row.sourceBrewId,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  static domain.EquipmentItem _mapEquipment(EquipmentItem row) =>
      domain.EquipmentItem(
        id: row.id,
        name: row.name,
        type: EquipmentType.fromCode(row.type),
        brandModel: row.brandModel,
        notes: row.notes,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
      );

  static AppPreferences _mapPrefs(AppSetting row) => AppPreferences(
    themePref: AppThemePref.fromCode(row.themePref),
    weightUnit: WeightUnit.fromCode(row.weightUnit),
    tempUnit: TempUnit.fromCode(row.tempUnit),
    notificationsEnabled: row.notificationsEnabled,
    onboardingCompleted: row.onboardingCompleted,
    digestEnabled: row.digestEnabled,
    digestHour: row.digestHour,
    lowStockThresholdGrams: row.lowStockThresholdGrams,
    freshnessAlertDays: row.freshnessAlertDays,
  );
}
