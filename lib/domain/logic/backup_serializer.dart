import 'dart:convert';

import '../models/app_preferences.dart';
import '../models/brew_records.dart';
import '../models/equipment_type.dart';
import '../models/roast_level.dart';

/// Thrown when a JSON backup fails schema or field validation.
class BackupValidationException implements Exception {
  const BackupValidationException(this.message, [this.details = const []]);

  final String message;
  final List<String> details;

  @override
  String toString() {
    if (details.isEmpty) return message;
    return '$message\n- ${details.join('\n- ')}';
  }
}

/// Versioned JSON export/import serializer with strict validation.
abstract final class BackupSerializer {
  static const int currentSchemaVersion = 1;
  static const String appIdentifier = 'BrewLog';

  static String encode(BackupPayload payload) {
    final map = <String, Object?>{
      'app': appIdentifier,
      'schemaVersion': payload.schemaVersion,
      'exportedAt': payload.exportedAt.toUtc().toIso8601String(),
      'preferences': {
        'themePref': payload.preferences.themePref.code,
        'weightUnit': payload.preferences.weightUnit.code,
        'tempUnit': payload.preferences.tempUnit.code,
        'notificationsEnabled': payload.preferences.notificationsEnabled,
        'onboardingCompleted': payload.preferences.onboardingCompleted,
        'digestEnabled': payload.preferences.digestEnabled,
        'digestHour': payload.preferences.digestHour,
        'lowStockThresholdGrams': payload.preferences.lowStockThresholdGrams,
        'freshnessAlertDays': payload.preferences.freshnessAlertDays,
      },
      'beans': payload.beans
          .map(
            (b) => {
              'id': b.id,
              'name': b.name,
              'roaster': b.roaster,
              'origin': b.origin,
              'roastDate': b.roastDate?.toUtc().toIso8601String(),
              'roastLevel': b.roastLevel.code,
              'bagSizeGrams': b.bagSizeGrams,
              'remainingGrams': b.remainingGrams,
              'price': b.price,
              'notes': b.notes,
              'photoPath': b.photoPath,
              'isFinished': b.isFinished,
              'isArchived': b.isArchived,
              'createdAt': b.createdAt.toUtc().toIso8601String(),
              'updatedAt': b.updatedAt.toUtc().toIso8601String(),
            },
          )
          .toList(),
      'methods': payload.methods
          .map(
            (m) => {
              'id': m.id,
              'name': m.name,
              'notes': m.notes,
              'defaultRatio': m.defaultRatio,
              'defaultTempC': m.defaultTempC,
              'createdAt': m.createdAt.toUtc().toIso8601String(),
              'updatedAt': m.updatedAt.toUtc().toIso8601String(),
            },
          )
          .toList(),
      'brews': payload.brews
          .map(
            (b) => {
              'id': b.id,
              'beanId': b.beanId,
              'methodId': b.methodId,
              'brewedAt': b.brewedAt.toUtc().toIso8601String(),
              'doseGrams': b.doseGrams,
              'yieldGrams': b.yieldGrams,
              'waterTempC': b.waterTempC,
              'grindSetting': b.grindSetting,
              'brewTimeSeconds': b.brewTimeSeconds,
              'rating': b.rating,
              'tastingNotes': b.tastingNotes,
              'flavourTags': b.flavourTags,
              'isFavourite': b.isFavourite,
              'createdAt': b.createdAt.toUtc().toIso8601String(),
              'updatedAt': b.updatedAt.toUtc().toIso8601String(),
            },
          )
          .toList(),
      'recipes': payload.recipes
          .map(
            (r) => {
              'id': r.id,
              'name': r.name,
              'methodId': r.methodId,
              'doseGrams': r.doseGrams,
              'yieldGrams': r.yieldGrams,
              'waterTempC': r.waterTempC,
              'grindSetting': r.grindSetting,
              'brewTimeSeconds': r.brewTimeSeconds,
              'notes': r.notes,
              'sourceBrewId': r.sourceBrewId,
              'createdAt': r.createdAt.toUtc().toIso8601String(),
              'updatedAt': r.updatedAt.toUtc().toIso8601String(),
            },
          )
          .toList(),
      'equipment': payload.equipment
          .map(
            (e) => {
              'id': e.id,
              'name': e.name,
              'type': e.type.code,
              'brandModel': e.brandModel,
              'notes': e.notes,
              'createdAt': e.createdAt.toUtc().toIso8601String(),
              'updatedAt': e.updatedAt.toUtc().toIso8601String(),
            },
          )
          .toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(map);
  }

  /// Strictly decodes and validates a BrewLog JSON backup string.
  static BackupPayload decode(String rawJson) {
    final trimmed = rawJson.trim();
    if (trimmed.isEmpty) {
      throw const BackupValidationException('Backup JSON is empty.');
    }

    final Object? decoded;
    try {
      decoded = jsonDecode(trimmed);
    } on FormatException catch (e) {
      throw BackupValidationException('Invalid JSON syntax: ${e.message}');
    }

    if (decoded is! Map<String, Object?>) {
      throw const BackupValidationException(
        'Backup root must be a JSON object.',
      );
    }

    final errors = <String>[];

    final app = decoded['app'];
    if (app != appIdentifier) {
      errors.add('Expected "app" to be "$appIdentifier".');
    }

    final schemaVersion = decoded['schemaVersion'];
    if (schemaVersion is! int || schemaVersion != currentSchemaVersion) {
      errors.add(
        'Unsupported "schemaVersion" ($schemaVersion). Expected $currentSchemaVersion.',
      );
    }

    final exportedAt = _requireDate(decoded, 'exportedAt', 'root', errors);
    final preferences = _parsePreferences(decoded['preferences'], errors);
    final methods = _parseMethods(decoded['methods'], errors);
    final beans = _parseBeans(decoded['beans'], errors);

    final methodIds = methods.map((m) => m.id).toSet();
    final beanIds = beans.map((b) => b.id).toSet();

    final brews = _parseBrews(decoded['brews'], beanIds, methodIds, errors);
    final brewIds = brews.map((b) => b.id).toSet();

    final recipes = _parseRecipes(
      decoded['recipes'],
      methodIds,
      brewIds,
      errors,
    );
    final equipment = _parseEquipment(decoded['equipment'], errors);

    if (errors.isNotEmpty) {
      throw BackupValidationException(
        'Backup validation failed with ${errors.length} error(s).',
        errors,
      );
    }

    return BackupPayload(
      schemaVersion: currentSchemaVersion,
      exportedAt: exportedAt!,
      preferences: preferences,
      beans: beans,
      methods: methods,
      brews: brews,
      recipes: recipes,
      equipment: equipment,
    );
  }

  static AppPreferences _parsePreferences(Object? raw, List<String> errors) {
    if (raw == null) return const AppPreferences();
    if (raw is! Map<String, Object?>) {
      errors.add('"preferences" must be an object.');
      return const AppPreferences();
    }

    final themeRaw = raw['themePref'];
    if (themeRaw != null &&
        (themeRaw is! String || !AppThemePref.isValidCode(themeRaw))) {
      errors.add('preferences.themePref has invalid value "$themeRaw".');
    }
    final weightRaw = raw['weightUnit'];
    if (weightRaw != null &&
        (weightRaw is! String || !WeightUnit.isValidCode(weightRaw))) {
      errors.add('preferences.weightUnit has invalid value "$weightRaw".');
    }
    final tempRaw = raw['tempUnit'];
    if (tempRaw != null &&
        (tempRaw is! String || !TempUnit.isValidCode(tempRaw))) {
      errors.add('preferences.tempUnit has invalid value "$tempRaw".');
    }
    final notifRaw = raw['notificationsEnabled'];
    if (notifRaw != null && notifRaw is! bool) {
      errors.add('preferences.notificationsEnabled must be a boolean.');
    }
    final onboardRaw = raw['onboardingCompleted'];
    if (onboardRaw != null && onboardRaw is! bool) {
      errors.add('preferences.onboardingCompleted must be a boolean.');
    }
    // Lab preference fields are optional so v1 backups still import.
    final digestRaw = raw['digestEnabled'];
    if (digestRaw != null && digestRaw is! bool) {
      errors.add('preferences.digestEnabled must be a boolean.');
    }
    final digestHourRaw = raw['digestHour'];
    if (digestHourRaw != null &&
        (digestHourRaw is! int || digestHourRaw < 0 || digestHourRaw > 23)) {
      errors.add('preferences.digestHour must be an integer in 0-23.');
    }
    final lowStockRaw = raw['lowStockThresholdGrams'];
    if (lowStockRaw != null && (lowStockRaw is! num || lowStockRaw < 0)) {
      errors.add('preferences.lowStockThresholdGrams must be >= 0.');
    }
    final freshDaysRaw = raw['freshnessAlertDays'];
    if (freshDaysRaw != null &&
        (freshDaysRaw is! int || freshDaysRaw < 0 || freshDaysRaw > 60)) {
      errors.add('preferences.freshnessAlertDays must be an integer in 0-60.');
    }

    return AppPreferences(
      themePref: AppThemePref.fromCode(themeRaw is String ? themeRaw : null),
      weightUnit: WeightUnit.fromCode(weightRaw is String ? weightRaw : null),
      tempUnit: TempUnit.fromCode(tempRaw is String ? tempRaw : null),
      notificationsEnabled: notifRaw is bool ? notifRaw : false,
      onboardingCompleted: onboardRaw is bool ? onboardRaw : false,
      digestEnabled: digestRaw is bool ? digestRaw : false,
      digestHour: digestHourRaw is int ? digestHourRaw : 8,
      lowStockThresholdGrams: lowStockRaw is num ? lowStockRaw.toDouble() : 60,
      freshnessAlertDays: freshDaysRaw is int ? freshDaysRaw : 7,
    );
  }

  static List<CoffeeBean> _parseBeans(Object? raw, List<String> errors) {
    if (raw is! List<Object?>) {
      errors.add('"beans" must be a JSON array.');
      return const [];
    }
    final seenIds = <int>{};
    final items = <CoffeeBean>[];
    for (int i = 0; i < raw.length; i++) {
      final path = 'beans[$i]';
      final row = raw[i];
      if (row is! Map<String, Object?>) {
        errors.add('$path must be an object.');
        continue;
      }
      final id = _requirePositiveInt(row, 'id', path, errors);
      if (id != null && !seenIds.add(id)) {
        errors.add('$path.id ($id) is duplicated.');
      }
      final name = _requireString(row, 'name', path, errors, maxLength: 80);
      final roastLevelRaw = _requireString(row, 'roastLevel', path, errors);
      if (roastLevelRaw != null && !RoastLevel.isValidCode(roastLevelRaw)) {
        errors.add('$path.roastLevel "$roastLevelRaw" is invalid.');
      }
      final bagSize = _requireDouble(
        row,
        'bagSizeGrams',
        path,
        errors,
        min: 0.01,
      );
      final remaining = _requireDouble(
        row,
        'remainingGrams',
        path,
        errors,
        min: 0,
      );
      if (bagSize != null && remaining != null && remaining > bagSize + 0.01) {
        errors.add('$path.remainingGrams exceeds bagSizeGrams.');
      }
      final price = _optionalDouble(row, 'price', path, errors, min: 0);
      final roastDate = _optionalDate(row, 'roastDate', path, errors);
      final roaster = _optionalString(row, 'roaster', path, errors);
      final origin = _optionalString(row, 'origin', path, errors);
      final notes = _optionalString(
        row,
        'notes',
        path,
        errors,
        maxLength: 2000,
      );
      final photoPath = _optionalString(
        row,
        'photoPath',
        path,
        errors,
        maxLength: 500,
      );
      final isFinished =
          _optionalBool(row, 'isFinished', path, errors) ?? false;
      final isArchived =
          _optionalBool(row, 'isArchived', path, errors) ?? false;
      final createdAt = _requireDate(row, 'createdAt', path, errors);
      final updatedAt = _requireDate(row, 'updatedAt', path, errors);

      if (id != null &&
          name != null &&
          bagSize != null &&
          remaining != null &&
          createdAt != null &&
          updatedAt != null) {
        items.add(
          CoffeeBean(
            id: id,
            name: name,
            roaster: roaster,
            origin: origin,
            roastDate: roastDate,
            roastLevel: RoastLevel.fromCode(roastLevelRaw),
            bagSizeGrams: bagSize,
            remainingGrams: remaining,
            price: price,
            notes: notes,
            photoPath: photoPath,
            isFinished: isFinished,
            isArchived: isArchived,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
        );
      }
    }
    return items;
  }

  static List<BrewMethod> _parseMethods(Object? raw, List<String> errors) {
    if (raw is! List<Object?>) {
      errors.add('"methods" must be a JSON array.');
      return const [];
    }
    final seenIds = <int>{};
    final items = <BrewMethod>[];
    for (int i = 0; i < raw.length; i++) {
      final path = 'methods[$i]';
      final row = raw[i];
      if (row is! Map<String, Object?>) {
        errors.add('$path must be an object.');
        continue;
      }
      final id = _requirePositiveInt(row, 'id', path, errors);
      if (id != null && !seenIds.add(id)) {
        errors.add('$path.id ($id) is duplicated.');
      }
      final name = _requireString(row, 'name', path, errors, maxLength: 60);
      final notes = _optionalString(
        row,
        'notes',
        path,
        errors,
        maxLength: 1000,
      );
      final defaultRatio = _optionalDouble(
        row,
        'defaultRatio',
        path,
        errors,
        min: 0.1,
        max: 100,
      );
      final defaultTempC = _optionalDouble(
        row,
        'defaultTempC',
        path,
        errors,
        min: 0,
        max: 105,
      );
      final createdAt = _requireDate(row, 'createdAt', path, errors);
      final updatedAt = _requireDate(row, 'updatedAt', path, errors);

      if (id != null &&
          name != null &&
          createdAt != null &&
          updatedAt != null) {
        items.add(
          BrewMethod(
            id: id,
            name: name,
            notes: notes,
            defaultRatio: defaultRatio,
            defaultTempC: defaultTempC,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
        );
      }
    }
    return items;
  }

  static List<BrewSession> _parseBrews(
    Object? raw,
    Set<int> validBeanIds,
    Set<int> validMethodIds,
    List<String> errors,
  ) {
    if (raw is! List<Object?>) {
      errors.add('"brews" must be a JSON array.');
      return const [];
    }
    final seenIds = <int>{};
    final items = <BrewSession>[];
    for (int i = 0; i < raw.length; i++) {
      final path = 'brews[$i]';
      final row = raw[i];
      if (row is! Map<String, Object?>) {
        errors.add('$path must be an object.');
        continue;
      }
      final id = _requirePositiveInt(row, 'id', path, errors);
      if (id != null && !seenIds.add(id)) {
        errors.add('$path.id ($id) is duplicated.');
      }
      final beanId = _optionalPositiveInt(row, 'beanId', path, errors);
      if (beanId != null && !validBeanIds.contains(beanId)) {
        errors.add('$path.beanId ($beanId) does not match any bean.');
      }
      final methodId = _optionalPositiveInt(row, 'methodId', path, errors);
      if (methodId != null && !validMethodIds.contains(methodId)) {
        errors.add('$path.methodId ($methodId) does not match any method.');
      }
      final brewedAt = _requireDate(row, 'brewedAt', path, errors);
      final dose = _requireDouble(row, 'doseGrams', path, errors, min: 0.01);
      final yieldG = _requireDouble(row, 'yieldGrams', path, errors, min: 0.01);
      final tempC = _optionalDouble(
        row,
        'waterTempC',
        path,
        errors,
        min: 0,
        max: 105,
      );
      final grind = _optionalString(row, 'grindSetting', path, errors);
      final timeSec = _optionalNonNegInt(row, 'brewTimeSeconds', path, errors);
      final rating = _optionalDouble(
        row,
        'rating',
        path,
        errors,
        min: 1.0,
        max: 5.0,
      );
      final tastingNotes = _optionalString(
        row,
        'tastingNotes',
        path,
        errors,
        maxLength: 2000,
      );
      final tags = _optionalStringList(row, 'flavourTags', path, errors);
      final isFavourite =
          _optionalBool(row, 'isFavourite', path, errors) ?? false;
      final createdAt = _requireDate(row, 'createdAt', path, errors);
      final updatedAt = _requireDate(row, 'updatedAt', path, errors);

      if (id != null &&
          brewedAt != null &&
          dose != null &&
          yieldG != null &&
          createdAt != null &&
          updatedAt != null) {
        items.add(
          BrewSession(
            id: id,
            beanId: beanId,
            methodId: methodId,
            brewedAt: brewedAt,
            doseGrams: dose,
            yieldGrams: yieldG,
            waterTempC: tempC,
            grindSetting: grind,
            brewTimeSeconds: timeSec,
            rating: rating,
            tastingNotes: tastingNotes,
            flavourTags: tags,
            isFavourite: isFavourite,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
        );
      }
    }
    return items;
  }

  static List<BrewRecipe> _parseRecipes(
    Object? raw,
    Set<int> validMethodIds,
    Set<int> validBrewIds,
    List<String> errors,
  ) {
    if (raw is! List<Object?>) {
      errors.add('"recipes" must be a JSON array.');
      return const [];
    }
    final seenIds = <int>{};
    final items = <BrewRecipe>[];
    for (int i = 0; i < raw.length; i++) {
      final path = 'recipes[$i]';
      final row = raw[i];
      if (row is! Map<String, Object?>) {
        errors.add('$path must be an object.');
        continue;
      }
      final id = _requirePositiveInt(row, 'id', path, errors);
      if (id != null && !seenIds.add(id)) {
        errors.add('$path.id ($id) is duplicated.');
      }
      final name = _requireString(row, 'name', path, errors, maxLength: 80);
      final methodId = _optionalPositiveInt(row, 'methodId', path, errors);
      if (methodId != null && !validMethodIds.contains(methodId)) {
        errors.add('$path.methodId ($methodId) does not match any method.');
      }
      final sourceBrewId = _optionalPositiveInt(
        row,
        'sourceBrewId',
        path,
        errors,
      );
      if (sourceBrewId != null && !validBrewIds.contains(sourceBrewId)) {
        errors.add(
          '$path.sourceBrewId ($sourceBrewId) does not match any brew.',
        );
      }
      final dose = _requireDouble(row, 'doseGrams', path, errors, min: 0.01);
      final yieldG = _requireDouble(row, 'yieldGrams', path, errors, min: 0.01);
      final tempC = _optionalDouble(
        row,
        'waterTempC',
        path,
        errors,
        min: 0,
        max: 105,
      );
      final grind = _optionalString(row, 'grindSetting', path, errors);
      final timeSec = _optionalNonNegInt(row, 'brewTimeSeconds', path, errors);
      final notes = _optionalString(
        row,
        'notes',
        path,
        errors,
        maxLength: 1000,
      );
      final createdAt = _requireDate(row, 'createdAt', path, errors);
      final updatedAt = _requireDate(row, 'updatedAt', path, errors);

      if (id != null &&
          name != null &&
          dose != null &&
          yieldG != null &&
          createdAt != null &&
          updatedAt != null) {
        items.add(
          BrewRecipe(
            id: id,
            name: name,
            methodId: methodId,
            doseGrams: dose,
            yieldGrams: yieldG,
            waterTempC: tempC,
            grindSetting: grind,
            brewTimeSeconds: timeSec,
            notes: notes,
            sourceBrewId: sourceBrewId,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
        );
      }
    }
    return items;
  }

  static List<EquipmentItem> _parseEquipment(Object? raw, List<String> errors) {
    if (raw is! List<Object?>) {
      errors.add('"equipment" must be a JSON array.');
      return const [];
    }
    final seenIds = <int>{};
    final items = <EquipmentItem>[];
    for (int i = 0; i < raw.length; i++) {
      final path = 'equipment[$i]';
      final row = raw[i];
      if (row is! Map<String, Object?>) {
        errors.add('$path must be an object.');
        continue;
      }
      final id = _requirePositiveInt(row, 'id', path, errors);
      if (id != null && !seenIds.add(id)) {
        errors.add('$path.id ($id) is duplicated.');
      }
      final name = _requireString(row, 'name', path, errors, maxLength: 80);
      final typeRaw = _requireString(row, 'type', path, errors);
      if (typeRaw != null && !EquipmentType.isValidCode(typeRaw)) {
        errors.add('$path.type "$typeRaw" is invalid.');
      }
      final brandModel = _optionalString(row, 'brandModel', path, errors);
      final notes = _optionalString(
        row,
        'notes',
        path,
        errors,
        maxLength: 1000,
      );
      final createdAt = _requireDate(row, 'createdAt', path, errors);
      final updatedAt = _requireDate(row, 'updatedAt', path, errors);

      if (id != null &&
          name != null &&
          createdAt != null &&
          updatedAt != null) {
        items.add(
          EquipmentItem(
            id: id,
            name: name,
            type: EquipmentType.fromCode(typeRaw),
            brandModel: brandModel,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
        );
      }
    }
    return items;
  }

  static int? _requirePositiveInt(
    Map<String, Object?> row,
    String key,
    String path,
    List<String> errors,
  ) {
    final val = row[key];
    if (val is! int || val <= 0) {
      errors.add('$path.$key must be a positive integer.');
      return null;
    }
    return val;
  }

  static int? _optionalPositiveInt(
    Map<String, Object?> row,
    String key,
    String path,
    List<String> errors,
  ) {
    final val = row[key];
    if (val == null) return null;
    if (val is! int || val <= 0) {
      errors.add('$path.$key must be a positive integer or null.');
      return null;
    }
    return val;
  }

  static int? _optionalNonNegInt(
    Map<String, Object?> row,
    String key,
    String path,
    List<String> errors,
  ) {
    final val = row[key];
    if (val == null) return null;
    if (val is! int || val < 0) {
      errors.add('$path.$key must be a non-negative integer or null.');
      return null;
    }
    return val;
  }

  static double? _requireDouble(
    Map<String, Object?> row,
    String key,
    String path,
    List<String> errors, {
    double? min,
    double? max,
  }) {
    final val = row[key];
    if (val is! num || !val.toDouble().isFinite) {
      errors.add('$path.$key must be a finite number.');
      return null;
    }
    final d = val.toDouble();
    if (min != null && d < min) {
      errors.add('$path.$key ($d) must be >= $min.');
    }
    if (max != null && d > max) {
      errors.add('$path.$key ($d) must be <= $max.');
    }
    return d;
  }

  static double? _optionalDouble(
    Map<String, Object?> row,
    String key,
    String path,
    List<String> errors, {
    double? min,
    double? max,
  }) {
    final val = row[key];
    if (val == null) return null;
    return _requireDouble(row, key, path, errors, min: min, max: max);
  }

  static String? _requireString(
    Map<String, Object?> row,
    String key,
    String path,
    List<String> errors, {
    int maxLength = 200,
  }) {
    final val = row[key];
    if (val is! String || val.trim().isEmpty) {
      errors.add('$path.$key must be a non-empty string.');
      return null;
    }
    if (val.length > maxLength) {
      errors.add('$path.$key exceeds max length $maxLength.');
    }
    return val.trim();
  }

  static String? _optionalString(
    Map<String, Object?> row,
    String key,
    String path,
    List<String> errors, {
    int maxLength = 200,
  }) {
    final val = row[key];
    if (val == null) return null;
    if (val is! String) {
      errors.add('$path.$key must be a string or null.');
      return null;
    }
    if (val.length > maxLength) {
      errors.add('$path.$key exceeds max length $maxLength.');
    }
    return val;
  }

  static bool? _optionalBool(
    Map<String, Object?> row,
    String key,
    String path,
    List<String> errors,
  ) {
    final val = row[key];
    if (val == null) return null;
    if (val is! bool) {
      errors.add('$path.$key must be a boolean or null.');
      return null;
    }
    return val;
  }

  static DateTime? _requireDate(
    Map<String, Object?> row,
    String key,
    String path,
    List<String> errors,
  ) {
    final val = row[key];
    if (val is! String) {
      errors.add('$path.$key must be an ISO-8601 date string.');
      return null;
    }
    final parsed = DateTime.tryParse(val);
    if (parsed == null) {
      errors.add('$path.$key ("$val") is not a valid ISO-8601 date.');
      return null;
    }
    return parsed.toLocal();
  }

  static DateTime? _optionalDate(
    Map<String, Object?> row,
    String key,
    String path,
    List<String> errors,
  ) {
    final val = row[key];
    if (val == null) return null;
    return _requireDate(row, key, path, errors);
  }

  static List<String> _optionalStringList(
    Map<String, Object?> row,
    String key,
    String path,
    List<String> errors,
  ) {
    final val = row[key];
    if (val == null) return const [];
    if (val is! List<Object?>) {
      errors.add('$path.$key must be a JSON array of strings.');
      return const [];
    }
    final out = <String>[];
    for (int i = 0; i < val.length; i++) {
      final item = val[i];
      if (item is! String) {
        errors.add('$path.$key[$i] must be a string.');
      } else if (item.trim().isNotEmpty) {
        out.add(item.trim());
      }
    }
    return out;
  }
}
