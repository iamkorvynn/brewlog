import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../data/brewlog_repository.dart';
import '../data/lab_repository.dart';
import '../domain/logic/backup_serializer.dart';
import '../domain/logic/full_backup.dart';
import '../domain/logic/stats_calculator.dart';
import '../domain/models/app_preferences.dart';
import '../domain/models/brew_records.dart';
import '../domain/models/lab_records.dart';

/// Reactive controller mirroring Drift streams into memory for snappy UI updates.
class BrewLogController extends ChangeNotifier {
  BrewLogController(this.repository) : lab = LabRepository(repository.db) {
    _startSubscriptions();
    refreshLab();
  }

  final BrewLogRepository repository;

  /// Lab-module repository sharing the same Drift database.
  final LabRepository lab;

  final List<StreamSubscription<Object?>> _subs = [];
  bool _disposed = false;

  bool _isLoaded = false;
  bool get isLoaded => _isLoaded;

  int _loadedStreams = 0;
  int _prefsWriteVersion = 0;

  AppPreferences _preferences = const AppPreferences();
  AppPreferences get preferences => _preferences;

  List<CoffeeBean> _beans = const [];
  List<CoffeeBean> get beans => _beans;

  List<BrewMethod> _methods = const [];
  List<BrewMethod> get methods => _methods;

  List<BrewSession> _brews = const [];
  List<BrewSession> get brews => _brews;

  List<BrewRecipe> _recipes = const [];
  List<BrewRecipe> get recipes => _recipes;

  List<EquipmentItem> _equipment = const [];
  List<EquipmentItem> get equipment => _equipment;

  // --- BrewLog Lab slices (schema v2) ---
  List<ExtractionReading> _extractionReadings = const [];
  List<ExtractionReading> get extractionReadings => _extractionReadings;
  List<GrinderSettingLog> _grinderSettingLogs = const [];
  List<GrinderSettingLog> get grinderSettingLogs => _grinderSettingLogs;
  List<WaterRecipe> _waterRecipes = const [];
  List<WaterRecipe> get waterRecipes => _waterRecipes;
  List<TimerStep> _timerSteps = const [];
  List<TimerStep> get timerSteps => _timerSteps;
  List<TimerLap> _timerLaps = const [];
  List<TimerLap> get timerLaps => _timerLaps;
  List<FlavourEntry> _flavourEntries = const [];
  List<FlavourEntry> get flavourEntries => _flavourEntries;
  List<StorageEvent> _storageEvents = const [];
  List<StorageEvent> get storageEvents => _storageEvents;
  List<MaintenanceTask> _maintenanceTasks = const [];
  List<MaintenanceTask> get maintenanceTasks => _maintenanceTasks;
  List<WishlistItem> _wishlistItems = const [];
  List<WishlistItem> get wishlistItems => _wishlistItems;
  List<RoasterEntry> _roasterEntries = const [];
  List<RoasterEntry> get roasterEntries => _roasterEntries;
  List<RecipeVersion> _recipeVersions = const [];
  List<RecipeVersion> get recipeVersions => _recipeVersions;
  List<ExperimentNote> _experimentNotes = const [];
  List<ExperimentNote> get experimentNotes => _experimentNotes;
  List<SavedFilter> _savedFilters = const [];
  List<SavedFilter> get savedFilters => _savedFilters;
  List<BrewPhoto> _brewPhotos = const [];
  List<BrewPhoto> get brewPhotos => _brewPhotos;
  List<BackupSnapshot> _backupSnapshots = const [];
  List<BackupSnapshot> get backupSnapshots => _backupSnapshots;

  ThemeMode get themeMode {
    switch (_preferences.themePref) {
      case AppThemePref.light:
        return ThemeMode.light;
      case AppThemePref.dark:
        return ThemeMode.dark;
      case AppThemePref.system:
        return ThemeMode.system;
    }
  }

  Map<int, CoffeeBean> get beansById => {for (final b in _beans) b.id: b};

  Map<int, BrewMethod> get methodsById => {for (final m in _methods) m.id: m};

  List<CoffeeBean> get activeBeans =>
      _beans.where((b) => b.isActive).toList(growable: false);

  CoffeeBean? beanById(int? id) => id == null ? null : beansById[id];

  BrewMethod? methodById(int? id) => id == null ? null : methodsById[id];

  int brewCountForMethod(int methodId) =>
      _brews.where((b) => b.methodId == methodId).length;

  int brewCountForBean(int beanId) =>
      _brews.where((b) => b.beanId == beanId).length;

  List<BrewSession> brewsForBean(int beanId) =>
      _brews.where((b) => b.beanId == beanId).toList(growable: false);

  BrewStatsSnapshot stats({DateTime? now}) {
    return StatsCalculator.compute(
      beans: _beans,
      methods: _methods,
      brews: _brews,
      now: now,
    );
  }

  void _startSubscriptions() {
    void markLoaded() {
      _loadedStreams++;
      if (_loadedStreams >= 6) _isLoaded = true;
      _notify();
    }

    _subs.add(
      repository.watchPreferences().listen((value) {
        if (_prefsWriteVersion > 0) {
          if (!_isLoaded) markLoaded();
          return;
        }
        _preferences = value;
        markLoaded();
      }),
    );
    _subs.add(
      repository.watchAllBeans().listen((value) {
        _beans = value;
        markLoaded();
      }),
    );
    _subs.add(
      repository.watchAllMethods().listen((value) {
        _methods = value;
        markLoaded();
      }),
    );
    _subs.add(
      repository.watchAllBrews().listen((value) {
        _brews = value;
        markLoaded();
      }),
    );
    _subs.add(
      repository.watchAllRecipes().listen((value) {
        _recipes = value;
        markLoaded();
      }),
    );
    _subs.add(
      repository.watchAllEquipment().listen((value) {
        _equipment = value;
        markLoaded();
      }),
    );
  }

  /// Explicitly reloads every slice from SQLite (useful in widget tests or
  /// right after bulk actions).
  Future<void> refresh() async {
    final results = await Future.wait([
      repository.getPreferences(),
      repository.getAllBeans(),
      repository.getAllMethods(),
      repository.getAllBrews(),
      repository.getAllRecipes(),
      repository.getAllEquipment(),
    ]);
    _preferences = results[0] as AppPreferences;
    _beans = results[1] as List<CoffeeBean>;
    _methods = results[2] as List<BrewMethod>;
    _brews = results[3] as List<BrewSession>;
    _recipes = results[4] as List<BrewRecipe>;
    _equipment = results[5] as List<EquipmentItem>;
    _isLoaded = true;
    _notify();
    await refreshLab();
  }

  /// Total Lab records across all module slices.
  int get labRecordCount =>
      _extractionReadings.length +
      _grinderSettingLogs.length +
      _waterRecipes.length +
      _timerSteps.length +
      _timerLaps.length +
      _flavourEntries.length +
      _storageEvents.length +
      _maintenanceTasks.length +
      _wishlistItems.length +
      _roasterEntries.length +
      _recipeVersions.length +
      _experimentNotes.length +
      _savedFilters.length +
      _brewPhotos.length +
      _backupSnapshots.length;

  /// Reloads every Lab slice from SQLite.
  Future<void> refreshLab() async {
    final results = await Future.wait([
      lab.getAllExtractionReadings(),
      lab.getAllGrinderSettingLogs(),
      lab.getAllWaterRecipes(),
      lab.getAllTimerSteps(),
      lab.getAllTimerLaps(),
      lab.getAllFlavourEntries(),
      lab.getAllStorageEvents(),
      lab.getAllMaintenanceTasks(),
      lab.getAllWishlistItems(),
      lab.getAllRoasterEntries(),
      lab.getAllRecipeVersions(),
      lab.getAllExperimentNotes(),
      lab.getAllSavedFilters(),
      lab.getAllBrewPhotos(),
      lab.getAllBackupSnapshots(),
    ]);
    _extractionReadings = results[0] as List<ExtractionReading>;
    _grinderSettingLogs = results[1] as List<GrinderSettingLog>;
    _waterRecipes = results[2] as List<WaterRecipe>;
    _timerSteps = results[3] as List<TimerStep>;
    _timerLaps = results[4] as List<TimerLap>;
    _flavourEntries = results[5] as List<FlavourEntry>;
    _storageEvents = results[6] as List<StorageEvent>;
    _maintenanceTasks = results[7] as List<MaintenanceTask>;
    _wishlistItems = results[8] as List<WishlistItem>;
    _roasterEntries = results[9] as List<RoasterEntry>;
    _recipeVersions = results[10] as List<RecipeVersion>;
    _experimentNotes = results[11] as List<ExperimentNote>;
    _savedFilters = results[12] as List<SavedFilter>;
    _brewPhotos = results[13] as List<BrewPhoto>;
    _backupSnapshots = results[14] as List<BackupSnapshot>;
    _notify();
  }

  // ---------------------------------------------------------------------------
  // Beans
  // ---------------------------------------------------------------------------

  Future<int> createBean(BeanDraft draft) async {
    final id = await repository.createBean(draft);
    await refresh();
    return id;
  }

  Future<void> updateBean(int id, BeanDraft draft) async {
    await repository.updateBean(id, draft);
    await refresh();
  }

  Future<void> setBeanFinished(int id, bool finished) async {
    await repository.setBeanFinished(id, finished);
    await refresh();
  }

  Future<void> setBeanArchived(int id, bool archived) async {
    await repository.setBeanArchived(id, archived);
    await refresh();
  }

  Future<void> deleteBean(int id) async {
    await repository.deleteBean(id);
    await refresh();
  }

  // ---------------------------------------------------------------------------
  // Methods
  // ---------------------------------------------------------------------------

  Future<int> createMethod(MethodDraft draft) async {
    final id = await repository.createMethod(draft);
    await refresh();
    return id;
  }

  Future<void> updateMethod(int id, MethodDraft draft) async {
    await repository.updateMethod(id, draft);
    await refresh();
  }

  Future<void> deleteMethod(int id) async {
    await repository.deleteMethod(id);
    await refresh();
  }

  // ---------------------------------------------------------------------------
  // Brews
  // ---------------------------------------------------------------------------

  Future<int> logBrew(BrewDraft draft) async {
    final id = await repository.logBrew(draft);
    await refresh();
    return id;
  }

  Future<void> updateBrew(int id, BrewDraft draft) async {
    await repository.updateBrew(id, draft);
    await refresh();
  }

  Future<void> toggleBrewFavourite(int id, bool isFavourite) async {
    await repository.toggleBrewFavourite(id, isFavourite);
    await refresh();
  }

  Future<void> deleteBrew(int id) async {
    await repository.deleteBrew(id);
    await refresh();
  }

  // ---------------------------------------------------------------------------
  // Recipes
  // ---------------------------------------------------------------------------

  Future<int> createRecipe(RecipeDraft draft) async {
    final id = await repository.createRecipe(draft);
    await refresh();
    return id;
  }

  Future<void> updateRecipe(int id, RecipeDraft draft) async {
    await repository.updateRecipe(id, draft);
    await refresh();
  }

  Future<void> deleteRecipe(int id) async {
    await repository.deleteRecipe(id);
    await refresh();
  }

  // ---------------------------------------------------------------------------
  // Equipment
  // ---------------------------------------------------------------------------

  Future<int> createEquipment(EquipmentDraft draft) async {
    final id = await repository.createEquipment(draft);
    await refresh();
    return id;
  }

  Future<void> updateEquipment(int id, EquipmentDraft draft) async {
    await repository.updateEquipment(id, draft);
    await refresh();
  }

  Future<void> deleteEquipment(int id) async {
    await repository.deleteEquipment(id);
    await refresh();
  }

  // ---------------------------------------------------------------------------
  // Lab mutations (each reloads its slice so UI stays in sync)
  // ---------------------------------------------------------------------------

  Future<int> addExtractionReading(ExtractionReading record) async {
    final id = await lab.addExtractionReading(record);
    _extractionReadings = await lab.getAllExtractionReadings();
    _notify();
    return id;
  }

  Future<void> updateExtractionReading(ExtractionReading record) async {
    await lab.updateExtractionReading(record);
    _extractionReadings = await lab.getAllExtractionReadings();
    _notify();
  }

  Future<void> deleteExtractionReading(int id) async {
    await lab.deleteExtractionReading(id);
    _extractionReadings = await lab.getAllExtractionReadings();
    _notify();
  }

  Future<int> addGrinderSettingLog(GrinderSettingLog record) async {
    final id = await lab.addGrinderSettingLog(record);
    _grinderSettingLogs = await lab.getAllGrinderSettingLogs();
    _notify();
    return id;
  }

  Future<void> updateGrinderSettingLog(GrinderSettingLog record) async {
    await lab.updateGrinderSettingLog(record);
    _grinderSettingLogs = await lab.getAllGrinderSettingLogs();
    _notify();
  }

  Future<void> deleteGrinderSettingLog(int id) async {
    await lab.deleteGrinderSettingLog(id);
    _grinderSettingLogs = await lab.getAllGrinderSettingLogs();
    _notify();
  }

  Future<int> addWaterRecipe(WaterRecipe record) async {
    final id = await lab.addWaterRecipe(record);
    _waterRecipes = await lab.getAllWaterRecipes();
    _notify();
    return id;
  }

  Future<void> updateWaterRecipe(WaterRecipe record) async {
    await lab.updateWaterRecipe(record);
    _waterRecipes = await lab.getAllWaterRecipes();
    _notify();
  }

  Future<void> deleteWaterRecipe(int id) async {
    await lab.deleteWaterRecipe(id);
    _waterRecipes = await lab.getAllWaterRecipes();
    _notify();
  }

  Future<int> addTimerStep(TimerStep record) async {
    final id = await lab.addTimerStep(record);
    _timerSteps = await lab.getAllTimerSteps();
    _notify();
    return id;
  }

  Future<void> updateTimerStep(TimerStep record) async {
    await lab.updateTimerStep(record);
    _timerSteps = await lab.getAllTimerSteps();
    _notify();
  }

  Future<void> deleteTimerStep(int id) async {
    await lab.deleteTimerStep(id);
    _timerSteps = await lab.getAllTimerSteps();
    _notify();
  }

  Future<int> addTimerLap(TimerLap record) async {
    final id = await lab.addTimerLap(record);
    _timerLaps = await lab.getAllTimerLaps();
    _notify();
    return id;
  }

  Future<void> updateTimerLap(TimerLap record) async {
    await lab.updateTimerLap(record);
    _timerLaps = await lab.getAllTimerLaps();
    _notify();
  }

  Future<void> deleteTimerLap(int id) async {
    await lab.deleteTimerLap(id);
    _timerLaps = await lab.getAllTimerLaps();
    _notify();
  }

  Future<int> addFlavourEntry(FlavourEntry record) async {
    final id = await lab.addFlavourEntry(record);
    _flavourEntries = await lab.getAllFlavourEntries();
    _notify();
    return id;
  }

  Future<void> updateFlavourEntry(FlavourEntry record) async {
    await lab.updateFlavourEntry(record);
    _flavourEntries = await lab.getAllFlavourEntries();
    _notify();
  }

  Future<void> deleteFlavourEntry(int id) async {
    await lab.deleteFlavourEntry(id);
    _flavourEntries = await lab.getAllFlavourEntries();
    _notify();
  }

  Future<int> addStorageEvent(StorageEvent record) async {
    final id = await lab.addStorageEvent(record);
    _storageEvents = await lab.getAllStorageEvents();
    _notify();
    return id;
  }

  Future<void> updateStorageEvent(StorageEvent record) async {
    await lab.updateStorageEvent(record);
    _storageEvents = await lab.getAllStorageEvents();
    _notify();
  }

  Future<void> deleteStorageEvent(int id) async {
    await lab.deleteStorageEvent(id);
    _storageEvents = await lab.getAllStorageEvents();
    _notify();
  }

  Future<int> addMaintenanceTask(MaintenanceTask record) async {
    final id = await lab.addMaintenanceTask(record);
    _maintenanceTasks = await lab.getAllMaintenanceTasks();
    _notify();
    return id;
  }

  Future<void> updateMaintenanceTask(MaintenanceTask record) async {
    await lab.updateMaintenanceTask(record);
    _maintenanceTasks = await lab.getAllMaintenanceTasks();
    _notify();
  }

  Future<void> deleteMaintenanceTask(int id) async {
    await lab.deleteMaintenanceTask(id);
    _maintenanceTasks = await lab.getAllMaintenanceTasks();
    _notify();
  }

  Future<int> addWishlistItem(WishlistItem record) async {
    final id = await lab.addWishlistItem(record);
    _wishlistItems = await lab.getAllWishlistItems();
    _notify();
    return id;
  }

  Future<void> updateWishlistItem(WishlistItem record) async {
    await lab.updateWishlistItem(record);
    _wishlistItems = await lab.getAllWishlistItems();
    _notify();
  }

  Future<void> deleteWishlistItem(int id) async {
    await lab.deleteWishlistItem(id);
    _wishlistItems = await lab.getAllWishlistItems();
    _notify();
  }

  Future<int> addRoasterEntry(RoasterEntry record) async {
    final id = await lab.addRoasterEntry(record);
    _roasterEntries = await lab.getAllRoasterEntries();
    _notify();
    return id;
  }

  Future<void> updateRoasterEntry(RoasterEntry record) async {
    await lab.updateRoasterEntry(record);
    _roasterEntries = await lab.getAllRoasterEntries();
    _notify();
  }

  Future<void> deleteRoasterEntry(int id) async {
    await lab.deleteRoasterEntry(id);
    _roasterEntries = await lab.getAllRoasterEntries();
    _notify();
  }

  Future<int> addRecipeVersion(RecipeVersion record) async {
    final id = await lab.addRecipeVersion(record);
    _recipeVersions = await lab.getAllRecipeVersions();
    _notify();
    return id;
  }

  Future<void> updateRecipeVersion(RecipeVersion record) async {
    await lab.updateRecipeVersion(record);
    _recipeVersions = await lab.getAllRecipeVersions();
    _notify();
  }

  Future<void> deleteRecipeVersion(int id) async {
    await lab.deleteRecipeVersion(id);
    _recipeVersions = await lab.getAllRecipeVersions();
    _notify();
  }

  Future<int> addExperimentNote(ExperimentNote record) async {
    final id = await lab.addExperimentNote(record);
    _experimentNotes = await lab.getAllExperimentNotes();
    _notify();
    return id;
  }

  Future<void> updateExperimentNote(ExperimentNote record) async {
    await lab.updateExperimentNote(record);
    _experimentNotes = await lab.getAllExperimentNotes();
    _notify();
  }

  Future<void> deleteExperimentNote(int id) async {
    await lab.deleteExperimentNote(id);
    _experimentNotes = await lab.getAllExperimentNotes();
    _notify();
  }

  Future<int> addSavedFilter(SavedFilter record) async {
    final id = await lab.addSavedFilter(record);
    _savedFilters = await lab.getAllSavedFilters();
    _notify();
    return id;
  }

  Future<void> updateSavedFilter(SavedFilter record) async {
    await lab.updateSavedFilter(record);
    _savedFilters = await lab.getAllSavedFilters();
    _notify();
  }

  Future<void> deleteSavedFilter(int id) async {
    await lab.deleteSavedFilter(id);
    _savedFilters = await lab.getAllSavedFilters();
    _notify();
  }

  Future<int> addBrewPhoto(BrewPhoto record) async {
    final id = await lab.addBrewPhoto(record);
    _brewPhotos = await lab.getAllBrewPhotos();
    _notify();
    return id;
  }

  Future<void> updateBrewPhoto(BrewPhoto record) async {
    await lab.updateBrewPhoto(record);
    _brewPhotos = await lab.getAllBrewPhotos();
    _notify();
  }

  Future<void> deleteBrewPhoto(int id) async {
    await lab.deleteBrewPhoto(id);
    _brewPhotos = await lab.getAllBrewPhotos();
    _notify();
  }

  Future<int> addBackupSnapshot(BackupSnapshot record) async {
    final id = await lab.addBackupSnapshot(record);
    _backupSnapshots = await lab.getAllBackupSnapshots();
    _notify();
    return id;
  }

  Future<void> updateBackupSnapshot(BackupSnapshot record) async {
    await lab.updateBackupSnapshot(record);
    _backupSnapshots = await lab.getAllBackupSnapshots();
    _notify();
  }

  Future<void> deleteBackupSnapshot(int id) async {
    await lab.deleteBackupSnapshot(id);
    _backupSnapshots = await lab.getAllBackupSnapshots();
    _notify();
  }

  // ---------------------------------------------------------------------------
  // Preferences & Backup
  // ---------------------------------------------------------------------------

  Future<void> updatePreferences(AppPreferences next) async {
    _preferences = next;
    _prefsWriteVersion++;
    final version = _prefsWriteVersion;
    _notify();
    try {
      await repository.savePreferences(next);
    } finally {
      if (_prefsWriteVersion == version) {
        _prefsWriteVersion = 0;
      }
    }
  }

  Future<void> completeOnboarding() async {
    await updatePreferences(_preferences.copyWith(onboardingCompleted: true));
  }

  Future<void> setThemePref(AppThemePref pref) async {
    await updatePreferences(_preferences.copyWith(themePref: pref));
  }

  Future<void> setWeightUnit(WeightUnit unit) async {
    await updatePreferences(_preferences.copyWith(weightUnit: unit));
  }

  Future<void> setTempUnit(TempUnit unit) async {
    await updatePreferences(_preferences.copyWith(tempUnit: unit));
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    await updatePreferences(
      _preferences.copyWith(notificationsEnabled: enabled),
    );
  }

  Future<void> setDigestEnabled(bool enabled) async {
    await updatePreferences(_preferences.copyWith(digestEnabled: enabled));
  }

  Future<void> setDigestHour(int hour) async {
    await updatePreferences(_preferences.copyWith(digestHour: hour));
  }

  Future<void> setLowStockThresholdGrams(double grams) async {
    await updatePreferences(
      _preferences.copyWith(lowStockThresholdGrams: grams),
    );
  }

  Future<void> setFreshnessAlertDays(int days) async {
    await updatePreferences(_preferences.copyWith(freshnessAlertDays: days));
  }

  Future<String> exportJson() => repository.exportJson();

  Future<BackupPayload> importJson(String rawJson) async {
    final payload = BackupSerializer.decode(rawJson);
    await repository.importBackup(payload);
    await refresh();
    return payload;
  }

  // ---------------------------------------------------------------------------
  // Full backup (core + lab) and snapshots
  // ---------------------------------------------------------------------------

  Future<String> exportFullJson() async {
    final core = await repository.exportJson();
    return FullBackup.encode(
      corePayloadJson: core,
      labTables: FullBackup.labTablesFrom(
        extractionReadings: _extractionReadings,
        grinderSettingLogs: _grinderSettingLogs,
        waterRecipes: _waterRecipes,
        timerSteps: _timerSteps,
        timerLaps: _timerLaps,
        flavourEntries: _flavourEntries,
        storageEvents: _storageEvents,
        maintenanceTasks: _maintenanceTasks,
        wishlistItems: _wishlistItems,
        roasterEntries: _roasterEntries,
        recipeVersions: _recipeVersions,
        experimentNotes: _experimentNotes,
        savedFilters: _savedFilters,
        brewPhotos: _brewPhotos,
      ),
    );
  }

  /// Restores a full backup: core payload first (validates + replaces),
  /// then lab tables with ids preserved. Snapshots are kept.
  Future<void> importFullJson(String rawJson) async {
    final decoded = FullBackup.decode(rawJson);
    await importJson(decoded.corePayloadJson);
    final tables = decoded.labTables;
    List<T> rows<T>(String key, T Function(Map<String, Object?>) fromJson) => [
      for (final row in tables[key] ?? const []) fromJson(row),
    ];
    await lab.clearLabTables();
    await lab.restoreExtractionReadings(
      rows('extractionReadings', ExtractionReading.fromJson),
    );
    await lab.restoreGrinderSettingLogs(
      rows('grinderSettingLogs', GrinderSettingLog.fromJson),
    );
    await lab.restoreWaterRecipes(rows('waterRecipes', WaterRecipe.fromJson));
    await lab.restoreTimerSteps(rows('timerSteps', TimerStep.fromJson));
    await lab.restoreTimerLaps(rows('timerLaps', TimerLap.fromJson));
    await lab.restoreFlavourEntries(
      rows('flavourEntries', FlavourEntry.fromJson),
    );
    await lab.restoreStorageEvents(
      rows('storageEvents', StorageEvent.fromJson),
    );
    await lab.restoreMaintenanceTasks(
      rows('maintenanceTasks', MaintenanceTask.fromJson),
    );
    await lab.restoreWishlistItems(
      rows('wishlistItems', WishlistItem.fromJson),
    );
    await lab.restoreRoasterEntries(
      rows('roasterEntries', RoasterEntry.fromJson),
    );
    await lab.restoreRecipeVersions(
      rows('recipeVersions', RecipeVersion.fromJson),
    );
    await lab.restoreExperimentNotes(
      rows('experimentNotes', ExperimentNote.fromJson),
    );
    await lab.restoreSavedFilters(rows('savedFilters', SavedFilter.fromJson));
    await lab.restoreBrewPhotos(rows('brewPhotos', BrewPhoto.fromJson));
    await refresh();
  }

  /// Saves a checksummed in-app snapshot of the full backup.
  Future<int> createBackupSnapshot(String label) async {
    final payload = await exportFullJson();
    final now = DateTime.now();
    return addBackupSnapshot(
      BackupSnapshot(
        id: 0,
        label: label.trim().isEmpty
            ? 'Snapshot ${now.toIso8601String()}'
            : label.trim(),
        schemaVersion: FullBackup.exportVersion,
        payloadJson: payload,
        checksum: FullBackup.checksum(payload),
        sizeBytes: payload.length,
        createdAt: now,
      ),
    );
  }

  /// Restores a snapshot after verifying its checksum.
  Future<void> restoreBackupSnapshot(BackupSnapshot snapshot) async {
    if (!FullBackup.verifyChecksum(snapshot.payloadJson, snapshot.checksum)) {
      throw const FormatException(
        'Snapshot checksum mismatch — refusing to restore corrupt data.',
      );
    }
    await importFullJson(snapshot.payloadJson);
  }

  Future<void> clearAllData() async {
    await repository.clearAllData();
    await refresh();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    for (final sub in _subs) {
      sub.cancel();
    }
    super.dispose();
  }
}

/// InheritedWidget providing [BrewLogController] throughout the widget tree.
class BrewLogScope extends InheritedNotifier<BrewLogController> {
  const BrewLogScope({
    super.key,
    required BrewLogController controller,
    required super.child,
  }) : super(notifier: controller);

  static BrewLogController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<BrewLogScope>();
    assert(scope != null, 'No BrewLogScope found in widget tree.');
    return scope!.notifier!;
  }
}
