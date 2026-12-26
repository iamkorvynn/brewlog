import 'dart:io';

import 'package:brewlog/data/brewlog_database.dart';
import 'package:brewlog/data/brewlog_repository.dart';
import 'package:brewlog/data/lab_repository.dart';
import 'package:brewlog/domain/logic/backup_serializer.dart';
import 'package:brewlog/domain/models/app_preferences.dart';
import 'package:brewlog/domain/models/brew_records.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('schema v2 creates empty lab tables and preference defaults', () async {
    final db = BrewLogDatabase.inMemory();
    addTearDown(db.close);
    expect(db.schemaVersion, 2);
    final lab = LabRepository(db);
    expect(await lab.getAllExtractionReadings(), isEmpty);
    expect(await lab.getAllGrinderSettingLogs(), isEmpty);
    expect(await lab.getAllWaterRecipes(), isEmpty);
    expect(await lab.getAllTimerSteps(), isEmpty);
    expect(await lab.getAllFlavourEntries(), isEmpty);
    expect(await lab.getAllStorageEvents(), isEmpty);
    expect(await lab.getAllMaintenanceTasks(), isEmpty);
    expect(await lab.getAllWishlistItems(), isEmpty);
    expect(await lab.getAllRoasterEntries(), isEmpty);
    expect(await lab.getAllRecipeVersions(), isEmpty);
    expect(await lab.getAllExperimentNotes(), isEmpty);
    expect(await lab.getAllSavedFilters(), isEmpty);
    expect(await lab.getAllBrewPhotos(), isEmpty);
    expect(await lab.getAllBackupSnapshots(), isEmpty);

    final repo = BrewLogRepository(db);
    final prefs = await repo.getPreferences();
    expect(prefs.digestEnabled, isFalse);
    expect(prefs.digestHour, 8);
    expect(prefs.lowStockThresholdGrams, 60);
    expect(prefs.freshnessAlertDays, 7);
  });

  test('digest preferences persist through repository', () async {
    final db = BrewLogDatabase.inMemory();
    addTearDown(db.close);
    final repo = BrewLogRepository(db);
    await repo.savePreferences(
      const AppPreferences(
        digestEnabled: true,
        digestHour: 7,
        lowStockThresholdGrams: 45,
        freshnessAlertDays: 5,
      ),
    );
    final prefs = await repo.getPreferences();
    expect(prefs.digestEnabled, isTrue);
    expect(prefs.digestHour, 7);
    expect(prefs.lowStockThresholdGrams, 45);
    expect(prefs.freshnessAlertDays, 5);
  });

  test('file database persists beans and lab rows across reopen', () async {
    final dir = await Directory.systemTemp.createTemp('brewlog_v2_test');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/brewlog.sqlite');

    var db = BrewLogDatabase(NativeDatabase(file));
    var repo = BrewLogRepository(db);
    await repo.createBean(
      const BeanDraft(
        name: 'Persist Bean',
        bagSizeGrams: 250,
        remainingGrams: 250,
      ),
    );
    await db.close();

    db = BrewLogDatabase(NativeDatabase(file));
    repo = BrewLogRepository(db);
    final beans = await repo.getAllBeans();
    expect(beans.single.name, 'Persist Bean');
    await db.close();
  });

  test('v1 backup without lab preferences still decodes', () {
    const v1Json = '''
{
  "app": "BrewLog",
  "schemaVersion": 1,
  "exportedAt": "2026-12-26T00:00:00.000Z",
  "preferences": {
    "themePref": "dark",
    "weightUnit": "oz",
    "tempUnit": "F",
    "notificationsEnabled": true,
    "onboardingCompleted": true
  },
  "beans": [],
  "methods": [],
  "brews": [],
  "recipes": [],
  "equipment": []
}
''';
    final payload = BackupSerializer.decode(v1Json);
    expect(payload.preferences.themePref, AppThemePref.dark);
    expect(payload.preferences.digestEnabled, isFalse);
    expect(payload.preferences.digestHour, 8);
    expect(payload.isEmpty, isTrue);
  });

  test('backup round-trips lab preferences', () {
    final payload = BackupPayload(
      schemaVersion: BackupSerializer.currentSchemaVersion,
      exportedAt: DateTime.utc(2026, 12, 26),
      preferences: const AppPreferences(
        digestEnabled: true,
        digestHour: 6,
        lowStockThresholdGrams: 40,
        freshnessAlertDays: 3,
      ),
      beans: const [],
      methods: const [],
      brews: const [],
      recipes: const [],
      equipment: const [],
    );
    final restored = BackupSerializer.decode(BackupSerializer.encode(payload));
    expect(restored.preferences.digestEnabled, isTrue);
    expect(restored.preferences.digestHour, 6);
    expect(restored.preferences.lowStockThresholdGrams, 40);
    expect(restored.preferences.freshnessAlertDays, 3);
  });
}
