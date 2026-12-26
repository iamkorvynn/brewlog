import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../data/brewlog_repository.dart';
import '../domain/logic/backup_serializer.dart';
import '../domain/logic/stats_calculator.dart';
import '../domain/models/app_preferences.dart';
import '../domain/models/brew_records.dart';

/// Reactive controller mirroring Drift streams into memory for snappy UI updates.
class BrewLogController extends ChangeNotifier {
  BrewLogController(this.repository) {
    _startSubscriptions();
  }

  final BrewLogRepository repository;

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

  Future<String> exportJson() => repository.exportJson();

  Future<BackupPayload> importJson(String rawJson) async {
    final payload = BackupSerializer.decode(rawJson);
    await repository.importBackup(payload);
    await refresh();
    return payload;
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
