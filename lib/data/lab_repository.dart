import 'package:drift/drift.dart';

import '../domain/models/lab_records.dart' as lab;
import 'brewlog_database.dart' as db;

/// CRUD access for BrewLog Lab records (schema v2 tables).
///
/// Translates Drift rows to immutable domain records. Callers pass a record
/// with a placeholder id (0) to `add*`; the database assigns the real id.
class LabRepository {
  LabRepository(this.database);

  final db.BrewLogDatabase database;

  // --- ExtractionReading ---
  Future<List<lab.ExtractionReading>> getAllExtractionReadings() async {
    final rows = await (database.select(
      database.extractionReadings,
    )..orderBy([(t) => OrderingTerm.desc(t.measuredAt)])).get();
    return rows.map(_mapExtractionReading).toList(growable: false);
  }

  Future<int> addExtractionReading(lab.ExtractionReading record) => database
      .into(database.extractionReadings)
      .insert(_companionExtractionReading(record));

  Future<void> updateExtractionReading(lab.ExtractionReading record) async {
    await (database.update(database.extractionReadings)
          ..where((t) => t.id.equals(record.id)))
        .write(_companionExtractionReading(record));
  }

  Future<void> deleteExtractionReading(int id) async {
    await (database.delete(
      database.extractionReadings,
    )..where((t) => t.id.equals(id))).go();
  }

  db.ExtractionReadingsCompanion _companionExtractionReading(
    lab.ExtractionReading record,
  ) => db.ExtractionReadingsCompanion(
    brewId: Value(record.brewId),
    beanId: Value(record.beanId),
    measuredAt: Value(record.measuredAt),
    doseGrams: Value(record.doseGrams),
    yieldGrams: Value(record.yieldGrams),
    tdsPercent: Value(record.tdsPercent),
    waterTempC: Value(record.waterTempC),
    grindSetting: Value(record.grindSetting),
    notes: Value(record.notes),
    createdAt: Value(record.createdAt),
    updatedAt: Value(record.updatedAt),
  );

  lab.ExtractionReading _mapExtractionReading(db.ExtractionReading row) =>
      lab.ExtractionReading(
        id: row.id,
        brewId: row.brewId,
        beanId: row.beanId,
        measuredAt: row.measuredAt,
        doseGrams: row.doseGrams,
        yieldGrams: row.yieldGrams,
        tdsPercent: row.tdsPercent,
        waterTempC: row.waterTempC,
        grindSetting: row.grindSetting,
        notes: row.notes,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
      );

  // --- GrinderSettingLog ---
  Future<List<lab.GrinderSettingLog>> getAllGrinderSettingLogs() async {
    final rows = await (database.select(
      database.grinderSettingLogs,
    )..orderBy([(t) => OrderingTerm.desc(t.loggedAt)])).get();
    return rows.map(_mapGrinderSettingLog).toList(growable: false);
  }

  Future<int> addGrinderSettingLog(lab.GrinderSettingLog record) => database
      .into(database.grinderSettingLogs)
      .insert(_companionGrinderSettingLog(record));

  Future<void> updateGrinderSettingLog(lab.GrinderSettingLog record) async {
    await (database.update(database.grinderSettingLogs)
          ..where((t) => t.id.equals(record.id)))
        .write(_companionGrinderSettingLog(record));
  }

  Future<void> deleteGrinderSettingLog(int id) async {
    await (database.delete(
      database.grinderSettingLogs,
    )..where((t) => t.id.equals(id))).go();
  }

  db.GrinderSettingLogsCompanion _companionGrinderSettingLog(
    lab.GrinderSettingLog record,
  ) => db.GrinderSettingLogsCompanion(
    beanId: Value(record.beanId),
    methodId: Value(record.methodId),
    equipmentId: Value(record.equipmentId),
    settingLabel: Value(record.settingLabel),
    settingValue: Value(record.settingValue),
    dialedIn: Value(record.dialedIn),
    rating: Value(record.rating),
    notes: Value(record.notes),
    loggedAt: Value(record.loggedAt),
    createdAt: Value(record.createdAt),
    updatedAt: Value(record.updatedAt),
  );

  lab.GrinderSettingLog _mapGrinderSettingLog(db.GrinderSettingLog row) =>
      lab.GrinderSettingLog(
        id: row.id,
        beanId: row.beanId,
        methodId: row.methodId,
        equipmentId: row.equipmentId,
        settingLabel: row.settingLabel,
        settingValue: row.settingValue,
        dialedIn: row.dialedIn,
        rating: row.rating,
        notes: row.notes,
        loggedAt: row.loggedAt,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
      );

  // --- WaterRecipe ---
  Future<List<lab.WaterRecipe>> getAllWaterRecipes() async {
    final rows = await (database.select(
      database.waterRecipes,
    )..orderBy([(t) => OrderingTerm.asc(t.name)])).get();
    return rows.map(_mapWaterRecipe).toList(growable: false);
  }

  Future<int> addWaterRecipe(lab.WaterRecipe record) => database
      .into(database.waterRecipes)
      .insert(_companionWaterRecipe(record));

  Future<void> updateWaterRecipe(lab.WaterRecipe record) async {
    await (database.update(database.waterRecipes)
          ..where((t) => t.id.equals(record.id)))
        .write(_companionWaterRecipe(record));
  }

  Future<void> deleteWaterRecipe(int id) async {
    await (database.delete(
      database.waterRecipes,
    )..where((t) => t.id.equals(id))).go();
  }

  db.WaterRecipesCompanion _companionWaterRecipe(lab.WaterRecipe record) =>
      db.WaterRecipesCompanion(
        name: Value(record.name),
        volumeMl: Value(record.volumeMl),
        epsomGrams: Value(record.epsomGrams),
        gypsumGrams: Value(record.gypsumGrams),
        bakingSodaGrams: Value(record.bakingSodaGrams),
        calciumChlorideGrams: Value(record.calciumChlorideGrams),
        magnesiumChlorideGrams: Value(record.magnesiumChlorideGrams),
        potassiumBicarbonateGrams: Value(record.potassiumBicarbonateGrams),
        notes: Value(record.notes),
        createdAt: Value(record.createdAt),
        updatedAt: Value(record.updatedAt),
      );

  lab.WaterRecipe _mapWaterRecipe(db.WaterRecipe row) => lab.WaterRecipe(
    id: row.id,
    name: row.name,
    volumeMl: row.volumeMl,
    epsomGrams: row.epsomGrams,
    gypsumGrams: row.gypsumGrams,
    bakingSodaGrams: row.bakingSodaGrams,
    calciumChlorideGrams: row.calciumChlorideGrams,
    magnesiumChlorideGrams: row.magnesiumChlorideGrams,
    potassiumBicarbonateGrams: row.potassiumBicarbonateGrams,
    notes: row.notes,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  // --- TimerStep ---
  Future<List<lab.TimerStep>> getAllTimerSteps() async {
    final rows = await (database.select(
      database.timerSteps,
    )..orderBy([(t) => OrderingTerm.asc(t.sortOrder)])).get();
    return rows.map(_mapTimerStep).toList(growable: false);
  }

  Future<int> addTimerStep(lab.TimerStep record) =>
      database.into(database.timerSteps).insert(_companionTimerStep(record));

  Future<void> updateTimerStep(lab.TimerStep record) async {
    await (database.update(
      database.timerSteps,
    )..where((t) => t.id.equals(record.id))).write(_companionTimerStep(record));
  }

  Future<void> deleteTimerStep(int id) async {
    await (database.delete(
      database.timerSteps,
    )..where((t) => t.id.equals(id))).go();
  }

  db.TimerStepsCompanion _companionTimerStep(lab.TimerStep record) =>
      db.TimerStepsCompanion(
        methodId: Value(record.methodId),
        recipeId: Value(record.recipeId),
        title: Value(record.title),
        instruction: Value(record.instruction),
        durationSeconds: Value(record.durationSeconds),
        targetWaterGrams: Value(record.targetWaterGrams),
        sortOrder: Value(record.sortOrder),
        createdAt: Value(record.createdAt),
        updatedAt: Value(record.updatedAt),
      );

  lab.TimerStep _mapTimerStep(db.TimerStep row) => lab.TimerStep(
    id: row.id,
    methodId: row.methodId,
    recipeId: row.recipeId,
    title: row.title,
    instruction: row.instruction,
    durationSeconds: row.durationSeconds,
    targetWaterGrams: row.targetWaterGrams,
    sortOrder: row.sortOrder,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  // --- TimerLap ---
  Future<List<lab.TimerLap>> getAllTimerLaps() async {
    final rows = await (database.select(
      database.timerLaps,
    )..orderBy([(t) => OrderingTerm.desc(t.recordedAt)])).get();
    return rows.map(_mapTimerLap).toList(growable: false);
  }

  Future<int> addTimerLap(lab.TimerLap record) =>
      database.into(database.timerLaps).insert(_companionTimerLap(record));

  Future<void> updateTimerLap(lab.TimerLap record) async {
    await (database.update(
      database.timerLaps,
    )..where((t) => t.id.equals(record.id))).write(_companionTimerLap(record));
  }

  Future<void> deleteTimerLap(int id) async {
    await (database.delete(
      database.timerLaps,
    )..where((t) => t.id.equals(id))).go();
  }

  db.TimerLapsCompanion _companionTimerLap(lab.TimerLap record) =>
      db.TimerLapsCompanion(
        brewId: Value(record.brewId),
        sessionLabel: Value(record.sessionLabel),
        stepTitle: Value(record.stepTitle),
        splitSeconds: Value(record.splitSeconds),
        totalSeconds: Value(record.totalSeconds),
        recordedAt: Value(record.recordedAt),
        createdAt: Value(record.createdAt),
      );

  lab.TimerLap _mapTimerLap(db.TimerLap row) => lab.TimerLap(
    id: row.id,
    brewId: row.brewId,
    sessionLabel: row.sessionLabel,
    stepTitle: row.stepTitle,
    splitSeconds: row.splitSeconds,
    totalSeconds: row.totalSeconds,
    recordedAt: row.recordedAt,
    createdAt: row.createdAt,
  );

  // --- FlavourEntry ---
  Future<List<lab.FlavourEntry>> getAllFlavourEntries() async {
    final rows = await (database.select(
      database.flavourEntries,
    )..orderBy([(t) => OrderingTerm.desc(t.tastedAt)])).get();
    return rows.map(_mapFlavourEntry).toList(growable: false);
  }

  Future<int> addFlavourEntry(lab.FlavourEntry record) => database
      .into(database.flavourEntries)
      .insert(_companionFlavourEntry(record));

  Future<void> updateFlavourEntry(lab.FlavourEntry record) async {
    await (database.update(database.flavourEntries)
          ..where((t) => t.id.equals(record.id)))
        .write(_companionFlavourEntry(record));
  }

  Future<void> deleteFlavourEntry(int id) async {
    await (database.delete(
      database.flavourEntries,
    )..where((t) => t.id.equals(id))).go();
  }

  db.FlavourEntriesCompanion _companionFlavourEntry(lab.FlavourEntry record) =>
      db.FlavourEntriesCompanion(
        brewId: Value(record.brewId),
        beanId: Value(record.beanId),
        category: Value(record.category),
        descriptor: Value(record.descriptor),
        intensity: Value(record.intensity),
        notes: Value(record.notes),
        tastedAt: Value(record.tastedAt),
        createdAt: Value(record.createdAt),
        updatedAt: Value(record.updatedAt),
      );

  lab.FlavourEntry _mapFlavourEntry(db.FlavourEntry row) => lab.FlavourEntry(
    id: row.id,
    brewId: row.brewId,
    beanId: row.beanId,
    category: row.category,
    descriptor: row.descriptor,
    intensity: row.intensity,
    notes: row.notes,
    tastedAt: row.tastedAt,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  // --- StorageEvent ---
  Future<List<lab.StorageEvent>> getAllStorageEvents() async {
    final rows = await (database.select(
      database.storageEvents,
    )..orderBy([(t) => OrderingTerm.desc(t.occurredAt)])).get();
    return rows.map(_mapStorageEvent).toList(growable: false);
  }

  Future<int> addStorageEvent(lab.StorageEvent record) => database
      .into(database.storageEvents)
      .insert(_companionStorageEvent(record));

  Future<void> updateStorageEvent(lab.StorageEvent record) async {
    await (database.update(database.storageEvents)
          ..where((t) => t.id.equals(record.id)))
        .write(_companionStorageEvent(record));
  }

  Future<void> deleteStorageEvent(int id) async {
    await (database.delete(
      database.storageEvents,
    )..where((t) => t.id.equals(id))).go();
  }

  db.StorageEventsCompanion _companionStorageEvent(lab.StorageEvent record) =>
      db.StorageEventsCompanion(
        beanId: Value(record.beanId),
        eventType: Value(record.eventType),
        occurredAt: Value(record.occurredAt),
        grams: Value(record.grams),
        notes: Value(record.notes),
        createdAt: Value(record.createdAt),
      );

  lab.StorageEvent _mapStorageEvent(db.StorageEvent row) => lab.StorageEvent(
    id: row.id,
    beanId: row.beanId,
    eventType: row.eventType,
    occurredAt: row.occurredAt,
    grams: row.grams,
    notes: row.notes,
    createdAt: row.createdAt,
  );

  // --- MaintenanceTask ---
  Future<List<lab.MaintenanceTask>> getAllMaintenanceTasks() async {
    final rows = await (database.select(
      database.maintenanceTasks,
    )..orderBy([(t) => OrderingTerm.asc(t.nextDueAt)])).get();
    return rows.map(_mapMaintenanceTask).toList(growable: false);
  }

  Future<int> addMaintenanceTask(lab.MaintenanceTask record) => database
      .into(database.maintenanceTasks)
      .insert(_companionMaintenanceTask(record));

  Future<void> updateMaintenanceTask(lab.MaintenanceTask record) async {
    await (database.update(database.maintenanceTasks)
          ..where((t) => t.id.equals(record.id)))
        .write(_companionMaintenanceTask(record));
  }

  Future<void> deleteMaintenanceTask(int id) async {
    await (database.delete(
      database.maintenanceTasks,
    )..where((t) => t.id.equals(id))).go();
  }

  db.MaintenanceTasksCompanion _companionMaintenanceTask(
    lab.MaintenanceTask record,
  ) => db.MaintenanceTasksCompanion(
    equipmentId: Value(record.equipmentId),
    title: Value(record.title),
    taskType: Value(record.taskType),
    intervalDays: Value(record.intervalDays),
    lastDoneAt: Value(record.lastDoneAt),
    nextDueAt: Value(record.nextDueAt),
    completionCount: Value(record.completionCount),
    notes: Value(record.notes),
    isActive: Value(record.isActive),
    createdAt: Value(record.createdAt),
    updatedAt: Value(record.updatedAt),
  );

  lab.MaintenanceTask _mapMaintenanceTask(db.MaintenanceTask row) =>
      lab.MaintenanceTask(
        id: row.id,
        equipmentId: row.equipmentId,
        title: row.title,
        taskType: row.taskType,
        intervalDays: row.intervalDays,
        lastDoneAt: row.lastDoneAt,
        nextDueAt: row.nextDueAt,
        completionCount: row.completionCount,
        notes: row.notes,
        isActive: row.isActive,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
      );

  // --- WishlistItem ---
  Future<List<lab.WishlistItem>> getAllWishlistItems() async {
    final rows = await (database.select(
      database.wishlistItems,
    )..orderBy([(t) => OrderingTerm.desc(t.priority)])).get();
    return rows.map(_mapWishlistItem).toList(growable: false);
  }

  Future<int> addWishlistItem(lab.WishlistItem record) => database
      .into(database.wishlistItems)
      .insert(_companionWishlistItem(record));

  Future<void> updateWishlistItem(lab.WishlistItem record) async {
    await (database.update(database.wishlistItems)
          ..where((t) => t.id.equals(record.id)))
        .write(_companionWishlistItem(record));
  }

  Future<void> deleteWishlistItem(int id) async {
    await (database.delete(
      database.wishlistItems,
    )..where((t) => t.id.equals(id))).go();
  }

  db.WishlistItemsCompanion _companionWishlistItem(lab.WishlistItem record) =>
      db.WishlistItemsCompanion(
        name: Value(record.name),
        kind: Value(record.kind),
        roaster: Value(record.roaster),
        location: Value(record.location),
        priority: Value(record.priority),
        estimatedPrice: Value(record.estimatedPrice),
        notes: Value(record.notes),
        isDone: Value(record.isDone),
        createdAt: Value(record.createdAt),
        updatedAt: Value(record.updatedAt),
      );

  lab.WishlistItem _mapWishlistItem(db.WishlistItem row) => lab.WishlistItem(
    id: row.id,
    name: row.name,
    kind: row.kind,
    roaster: row.roaster,
    location: row.location,
    priority: row.priority,
    estimatedPrice: row.estimatedPrice,
    notes: row.notes,
    isDone: row.isDone,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  // --- RoasterEntry ---
  Future<List<lab.RoasterEntry>> getAllRoasterEntries() async {
    final rows = await (database.select(
      database.roasterEntries,
    )..orderBy([(t) => OrderingTerm.asc(t.name)])).get();
    return rows.map(_mapRoasterEntry).toList(growable: false);
  }

  Future<int> addRoasterEntry(lab.RoasterEntry record) => database
      .into(database.roasterEntries)
      .insert(_companionRoasterEntry(record));

  Future<void> updateRoasterEntry(lab.RoasterEntry record) async {
    await (database.update(database.roasterEntries)
          ..where((t) => t.id.equals(record.id)))
        .write(_companionRoasterEntry(record));
  }

  Future<void> deleteRoasterEntry(int id) async {
    await (database.delete(
      database.roasterEntries,
    )..where((t) => t.id.equals(id))).go();
  }

  db.RoasterEntriesCompanion _companionRoasterEntry(lab.RoasterEntry record) =>
      db.RoasterEntriesCompanion(
        name: Value(record.name),
        location: Value(record.location),
        website: Value(record.website),
        rating: Value(record.rating),
        notes: Value(record.notes),
        visited: Value(record.visited),
        createdAt: Value(record.createdAt),
        updatedAt: Value(record.updatedAt),
      );

  lab.RoasterEntry _mapRoasterEntry(db.RoasterEntry row) => lab.RoasterEntry(
    id: row.id,
    name: row.name,
    location: row.location,
    website: row.website,
    rating: row.rating,
    notes: row.notes,
    visited: row.visited,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  // --- RecipeVersion ---
  Future<List<lab.RecipeVersion>> getAllRecipeVersions() async {
    final rows = await (database.select(
      database.recipeVersions,
    )..orderBy([(t) => OrderingTerm.desc(t.versionNumber)])).get();
    return rows.map(_mapRecipeVersion).toList(growable: false);
  }

  Future<int> addRecipeVersion(lab.RecipeVersion record) => database
      .into(database.recipeVersions)
      .insert(_companionRecipeVersion(record));

  Future<void> updateRecipeVersion(lab.RecipeVersion record) async {
    await (database.update(database.recipeVersions)
          ..where((t) => t.id.equals(record.id)))
        .write(_companionRecipeVersion(record));
  }

  Future<void> deleteRecipeVersion(int id) async {
    await (database.delete(
      database.recipeVersions,
    )..where((t) => t.id.equals(id))).go();
  }

  db.RecipeVersionsCompanion _companionRecipeVersion(
    lab.RecipeVersion record,
  ) => db.RecipeVersionsCompanion(
    recipeId: Value(record.recipeId),
    versionNumber: Value(record.versionNumber),
    doseGrams: Value(record.doseGrams),
    yieldGrams: Value(record.yieldGrams),
    waterTempC: Value(record.waterTempC),
    grindSetting: Value(record.grindSetting),
    brewTimeSeconds: Value(record.brewTimeSeconds),
    changeSummary: Value(record.changeSummary),
    notes: Value(record.notes),
    createdAt: Value(record.createdAt),
  );

  lab.RecipeVersion _mapRecipeVersion(db.RecipeVersion row) =>
      lab.RecipeVersion(
        id: row.id,
        recipeId: row.recipeId,
        versionNumber: row.versionNumber,
        doseGrams: row.doseGrams,
        yieldGrams: row.yieldGrams,
        waterTempC: row.waterTempC,
        grindSetting: row.grindSetting,
        brewTimeSeconds: row.brewTimeSeconds,
        changeSummary: row.changeSummary,
        notes: row.notes,
        createdAt: row.createdAt,
      );

  // --- ExperimentNote ---
  Future<List<lab.ExperimentNote>> getAllExperimentNotes() async {
    final rows = await (database.select(
      database.experimentNotes,
    )..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])).get();
    return rows.map(_mapExperimentNote).toList(growable: false);
  }

  Future<int> addExperimentNote(lab.ExperimentNote record) => database
      .into(database.experimentNotes)
      .insert(_companionExperimentNote(record));

  Future<void> updateExperimentNote(lab.ExperimentNote record) async {
    await (database.update(database.experimentNotes)
          ..where((t) => t.id.equals(record.id)))
        .write(_companionExperimentNote(record));
  }

  Future<void> deleteExperimentNote(int id) async {
    await (database.delete(
      database.experimentNotes,
    )..where((t) => t.id.equals(id))).go();
  }

  db.ExperimentNotesCompanion _companionExperimentNote(
    lab.ExperimentNote record,
  ) => db.ExperimentNotesCompanion(
    name: Value(record.name),
    recipeId: Value(record.recipeId),
    variable: Value(record.variable),
    hypothesis: Value(record.hypothesis),
    variantA: Value(record.variantA),
    variantB: Value(record.variantB),
    resultNotes: Value(record.resultNotes),
    winner: Value(record.winner),
    ratingA: Value(record.ratingA),
    ratingB: Value(record.ratingB),
    createdAt: Value(record.createdAt),
    updatedAt: Value(record.updatedAt),
  );

  lab.ExperimentNote _mapExperimentNote(db.ExperimentNote row) =>
      lab.ExperimentNote(
        id: row.id,
        name: row.name,
        recipeId: row.recipeId,
        variable: row.variable,
        hypothesis: row.hypothesis,
        variantA: row.variantA,
        variantB: row.variantB,
        resultNotes: row.resultNotes,
        winner: row.winner,
        ratingA: row.ratingA,
        ratingB: row.ratingB,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
      );

  // --- SavedFilter ---
  Future<List<lab.SavedFilter>> getAllSavedFilters() async {
    final rows = await (database.select(
      database.savedFilters,
    )..orderBy([(t) => OrderingTerm.asc(t.name)])).get();
    return rows.map(_mapSavedFilter).toList(growable: false);
  }

  Future<int> addSavedFilter(lab.SavedFilter record) => database
      .into(database.savedFilters)
      .insert(_companionSavedFilter(record));

  Future<void> updateSavedFilter(lab.SavedFilter record) async {
    await (database.update(database.savedFilters)
          ..where((t) => t.id.equals(record.id)))
        .write(_companionSavedFilter(record));
  }

  Future<void> deleteSavedFilter(int id) async {
    await (database.delete(
      database.savedFilters,
    )..where((t) => t.id.equals(id))).go();
  }

  db.SavedFiltersCompanion _companionSavedFilter(lab.SavedFilter record) =>
      db.SavedFiltersCompanion(
        name: Value(record.name),
        scope: Value(record.scope),
        queryText: Value(record.queryText),
        minRating: Value(record.minRating),
        favouritesOnly: Value(record.favouritesOnly),
        roastLevel: Value(record.roastLevel),
        freshness: Value(record.freshness),
        sortOrder: Value(record.sortOrder),
        createdAt: Value(record.createdAt),
        updatedAt: Value(record.updatedAt),
      );

  lab.SavedFilter _mapSavedFilter(db.SavedFilter row) => lab.SavedFilter(
    id: row.id,
    name: row.name,
    scope: row.scope,
    queryText: row.queryText,
    minRating: row.minRating,
    favouritesOnly: row.favouritesOnly,
    roastLevel: row.roastLevel,
    freshness: row.freshness,
    sortOrder: row.sortOrder,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  // --- BrewPhoto ---
  Future<List<lab.BrewPhoto>> getAllBrewPhotos() async {
    final rows = await (database.select(
      database.brewPhotos,
    )..orderBy([(t) => OrderingTerm.desc(t.takenAt)])).get();
    return rows.map(_mapBrewPhoto).toList(growable: false);
  }

  Future<int> addBrewPhoto(lab.BrewPhoto record) =>
      database.into(database.brewPhotos).insert(_companionBrewPhoto(record));

  Future<void> updateBrewPhoto(lab.BrewPhoto record) async {
    await (database.update(
      database.brewPhotos,
    )..where((t) => t.id.equals(record.id))).write(_companionBrewPhoto(record));
  }

  Future<void> deleteBrewPhoto(int id) async {
    await (database.delete(
      database.brewPhotos,
    )..where((t) => t.id.equals(id))).go();
  }

  db.BrewPhotosCompanion _companionBrewPhoto(lab.BrewPhoto record) =>
      db.BrewPhotosCompanion(
        brewId: Value(record.brewId),
        beanId: Value(record.beanId),
        photoPath: Value(record.photoPath),
        caption: Value(record.caption),
        takenAt: Value(record.takenAt),
        createdAt: Value(record.createdAt),
      );

  lab.BrewPhoto _mapBrewPhoto(db.BrewPhoto row) => lab.BrewPhoto(
    id: row.id,
    brewId: row.brewId,
    beanId: row.beanId,
    photoPath: row.photoPath,
    caption: row.caption,
    takenAt: row.takenAt,
    createdAt: row.createdAt,
  );

  // --- BackupSnapshot ---
  Future<List<lab.BackupSnapshot>> getAllBackupSnapshots() async {
    final rows = await (database.select(
      database.backupSnapshots,
    )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();
    return rows.map(_mapBackupSnapshot).toList(growable: false);
  }

  Future<int> addBackupSnapshot(lab.BackupSnapshot record) => database
      .into(database.backupSnapshots)
      .insert(_companionBackupSnapshot(record));

  Future<void> updateBackupSnapshot(lab.BackupSnapshot record) async {
    await (database.update(database.backupSnapshots)
          ..where((t) => t.id.equals(record.id)))
        .write(_companionBackupSnapshot(record));
  }

  Future<void> deleteBackupSnapshot(int id) async {
    await (database.delete(
      database.backupSnapshots,
    )..where((t) => t.id.equals(id))).go();
  }

  db.BackupSnapshotsCompanion _companionBackupSnapshot(
    lab.BackupSnapshot record,
  ) => db.BackupSnapshotsCompanion(
    label: Value(record.label),
    schemaVersion: Value(record.schemaVersion),
    payloadJson: Value(record.payloadJson),
    checksum: Value(record.checksum),
    sizeBytes: Value(record.sizeBytes),
    createdAt: Value(record.createdAt),
  );

  lab.BackupSnapshot _mapBackupSnapshot(db.BackupSnapshot row) =>
      lab.BackupSnapshot(
        id: row.id,
        label: row.label,
        schemaVersion: row.schemaVersion,
        payloadJson: row.payloadJson,
        checksum: row.checksum,
        sizeBytes: row.sizeBytes,
        createdAt: row.createdAt,
      );

  // --- Backup restore (explicit ids preserved) ---
  Future<void> clearLabTables({bool keepSnapshots = true}) async {
    await database.transaction(() async {
      if (!keepSnapshots) await database.delete(database.backupSnapshots).go();
      await database.delete(database.brewPhotos).go();
      await database.delete(database.savedFilters).go();
      await database.delete(database.experimentNotes).go();
      await database.delete(database.recipeVersions).go();
      await database.delete(database.roasterEntries).go();
      await database.delete(database.wishlistItems).go();
      await database.delete(database.maintenanceTasks).go();
      await database.delete(database.storageEvents).go();
      await database.delete(database.flavourEntries).go();
      await database.delete(database.timerLaps).go();
      await database.delete(database.timerSteps).go();
      await database.delete(database.waterRecipes).go();
      await database.delete(database.grinderSettingLogs).go();
      await database.delete(database.extractionReadings).go();
    });
  }

  Future<void> restoreExtractionReadings(
    List<lab.ExtractionReading> records,
  ) async {
    for (final record in records) {
      await database
          .into(database.extractionReadings)
          .insert(
            _companionExtractionReading(record).copyWith(id: Value(record.id)),
          );
    }
  }

  Future<void> restoreGrinderSettingLogs(
    List<lab.GrinderSettingLog> records,
  ) async {
    for (final record in records) {
      await database
          .into(database.grinderSettingLogs)
          .insert(
            _companionGrinderSettingLog(record).copyWith(id: Value(record.id)),
          );
    }
  }

  Future<void> restoreWaterRecipes(List<lab.WaterRecipe> records) async {
    for (final record in records) {
      await database
          .into(database.waterRecipes)
          .insert(_companionWaterRecipe(record).copyWith(id: Value(record.id)));
    }
  }

  Future<void> restoreTimerSteps(List<lab.TimerStep> records) async {
    for (final record in records) {
      await database
          .into(database.timerSteps)
          .insert(_companionTimerStep(record).copyWith(id: Value(record.id)));
    }
  }

  Future<void> restoreTimerLaps(List<lab.TimerLap> records) async {
    for (final record in records) {
      await database
          .into(database.timerLaps)
          .insert(_companionTimerLap(record).copyWith(id: Value(record.id)));
    }
  }

  Future<void> restoreFlavourEntries(List<lab.FlavourEntry> records) async {
    for (final record in records) {
      await database
          .into(database.flavourEntries)
          .insert(
            _companionFlavourEntry(record).copyWith(id: Value(record.id)),
          );
    }
  }

  Future<void> restoreStorageEvents(List<lab.StorageEvent> records) async {
    for (final record in records) {
      await database
          .into(database.storageEvents)
          .insert(
            _companionStorageEvent(record).copyWith(id: Value(record.id)),
          );
    }
  }

  Future<void> restoreMaintenanceTasks(
    List<lab.MaintenanceTask> records,
  ) async {
    for (final record in records) {
      await database
          .into(database.maintenanceTasks)
          .insert(
            _companionMaintenanceTask(record).copyWith(id: Value(record.id)),
          );
    }
  }

  Future<void> restoreWishlistItems(List<lab.WishlistItem> records) async {
    for (final record in records) {
      await database
          .into(database.wishlistItems)
          .insert(
            _companionWishlistItem(record).copyWith(id: Value(record.id)),
          );
    }
  }

  Future<void> restoreRoasterEntries(List<lab.RoasterEntry> records) async {
    for (final record in records) {
      await database
          .into(database.roasterEntries)
          .insert(
            _companionRoasterEntry(record).copyWith(id: Value(record.id)),
          );
    }
  }

  Future<void> restoreRecipeVersions(List<lab.RecipeVersion> records) async {
    for (final record in records) {
      await database
          .into(database.recipeVersions)
          .insert(
            _companionRecipeVersion(record).copyWith(id: Value(record.id)),
          );
    }
  }

  Future<void> restoreExperimentNotes(List<lab.ExperimentNote> records) async {
    for (final record in records) {
      await database
          .into(database.experimentNotes)
          .insert(
            _companionExperimentNote(record).copyWith(id: Value(record.id)),
          );
    }
  }

  Future<void> restoreSavedFilters(List<lab.SavedFilter> records) async {
    for (final record in records) {
      await database
          .into(database.savedFilters)
          .insert(_companionSavedFilter(record).copyWith(id: Value(record.id)));
    }
  }

  Future<void> restoreBrewPhotos(List<lab.BrewPhoto> records) async {
    for (final record in records) {
      await database
          .into(database.brewPhotos)
          .insert(_companionBrewPhoto(record).copyWith(id: Value(record.id)));
    }
  }
}
