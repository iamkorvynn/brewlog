import 'dart:convert';

import '../models/lab_records.dart';

/// Versioned full backup: core v1 payload plus every Lab table, wrapped
/// with an export version and an FNV-1a checksum for integrity checks.
/// Snapshots store this payload in-app so users can roll back.
abstract final class FullBackup {
  static const int exportVersion = 2;
  static const String appIdentifier = 'BrewLog';

  /// FNV-1a 64-bit checksum as 16 hex chars.
  static String checksum(String payload) {
    var hash = 0xcbf29ce484222325;
    const prime = 0x100000001b3;
    for (final byte in utf8.encode(payload)) {
      hash ^= byte;
      hash = (hash * prime) & 0xFFFFFFFFFFFFFFFF;
    }
    // Format hi/lo 32-bit halves: Dart ints are signed 64-bit, so a
    // direct radix conversion can include a '-' sign (17 chars).
    final hi = (hash >> 32) & 0xFFFFFFFF;
    final lo = hash & 0xFFFFFFFF;
    return hi.toRadixString(16).padLeft(8, '0') +
        lo.toRadixString(16).padLeft(8, '0');
  }

  static bool verifyChecksum(String payload, String expected) =>
      checksum(payload) == expected.toLowerCase();

  /// Builds the full export JSON string.
  static String encode({
    required String corePayloadJson,
    required Map<String, List<Map<String, Object?>>> labTables,
    DateTime? now,
  }) {
    final core = jsonDecode(corePayloadJson);
    final map = <String, Object?>{
      'app': appIdentifier,
      'exportVersion': exportVersion,
      'exportedAt': (now ?? DateTime.now()).toUtc().toIso8601String(),
      'core': core,
      'lab': labTables,
    };
    return jsonEncode(map);
  }

  /// Parses and validates a full export. Throws [FormatException] with a
  /// plain message on any structural problem.
  static ({
    String corePayloadJson,
    Map<String, List<Map<String, Object?>>> labTables,
    DateTime? exportedAt,
  })
  decode(String rawJson) {
    final Object? decoded;
    try {
      decoded = jsonDecode(rawJson);
    } on FormatException {
      throw const FormatException('Backup is not valid JSON.');
    }
    if (decoded is! Map<String, Object?>) {
      throw const FormatException('Backup root must be a JSON object.');
    }
    if (decoded['app'] != appIdentifier) {
      throw const FormatException('Not a BrewLog backup.');
    }
    final version = decoded['exportVersion'];
    if (version is! int || version > exportVersion) {
      throw FormatException('Unsupported export version: $version.');
    }
    final core = decoded['core'];
    if (core is! Map<String, Object?>) {
      throw const FormatException('Backup is missing its core payload.');
    }
    final labRaw = decoded['lab'];
    final labTables = <String, List<Map<String, Object?>>>{};
    if (labRaw != null) {
      if (labRaw is! Map<String, Object?>) {
        throw const FormatException('Backup lab section is malformed.');
      }
      for (final entry in labRaw.entries) {
        final list = entry.value;
        if (list is! List) {
          throw FormatException('Lab table "${entry.key}" is not a list.');
        }
        labTables[entry.key] = [
          for (final row in list)
            if (row is Map<String, Object?>)
              row
            else
              throw FormatException(
                'Lab table "${entry.key}" has a malformed row.',
              ),
        ];
      }
    }
    final exportedRaw = decoded['exportedAt'];
    return (
      corePayloadJson: jsonEncode(core),
      labTables: labTables,
      exportedAt: exportedRaw is String ? DateTime.tryParse(exportedRaw) : null,
    );
  }

  /// Lab table name -> records, from controller slices.
  static Map<String, List<Map<String, Object?>>> labTablesFrom({
    required List<ExtractionReading> extractionReadings,
    required List<GrinderSettingLog> grinderSettingLogs,
    required List<WaterRecipe> waterRecipes,
    required List<TimerStep> timerSteps,
    required List<TimerLap> timerLaps,
    required List<FlavourEntry> flavourEntries,
    required List<StorageEvent> storageEvents,
    required List<MaintenanceTask> maintenanceTasks,
    required List<WishlistItem> wishlistItems,
    required List<RoasterEntry> roasterEntries,
    required List<RecipeVersion> recipeVersions,
    required List<ExperimentNote> experimentNotes,
    required List<SavedFilter> savedFilters,
    required List<BrewPhoto> brewPhotos,
  }) {
    return {
      'extractionReadings': [for (final r in extractionReadings) r.toJson()],
      'grinderSettingLogs': [for (final r in grinderSettingLogs) r.toJson()],
      'waterRecipes': [for (final r in waterRecipes) r.toJson()],
      'timerSteps': [for (final r in timerSteps) r.toJson()],
      'timerLaps': [for (final r in timerLaps) r.toJson()],
      'flavourEntries': [for (final r in flavourEntries) r.toJson()],
      'storageEvents': [for (final r in storageEvents) r.toJson()],
      'maintenanceTasks': [for (final r in maintenanceTasks) r.toJson()],
      'wishlistItems': [for (final r in wishlistItems) r.toJson()],
      'roasterEntries': [for (final r in roasterEntries) r.toJson()],
      'recipeVersions': [for (final r in recipeVersions) r.toJson()],
      'experimentNotes': [for (final r in experimentNotes) r.toJson()],
      'savedFilters': [for (final r in savedFilters) r.toJson()],
      'brewPhotos': [for (final r in brewPhotos) r.toJson()],
    };
  }

  static int totalLabRecords(Map<String, List<Map<String, Object?>>> tables) =>
      tables.values.fold(0, (sum, list) => sum + list.length);
}
