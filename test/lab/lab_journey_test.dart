import 'package:brewlog/data/brewlog_repository.dart';
import 'package:brewlog/domain/logic/extraction_calculator.dart';
import 'package:brewlog/domain/logic/reminder_digest.dart';
import 'package:brewlog/domain/models/lab_records.dart';
import 'package:flutter_test/flutter_test.dart';

import 'lab_harness.dart';

/// End-to-end Lab journey across modules sharing one database: bean ->
/// brews -> extraction/grinder/storage/maintenance -> digest -> backup.
void main() {
  late LabHarness harness;
  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  test('cross-module lab journey stays consistent', () async {
    final controller = harness.controller;
    final beanId = await controller.createBean(
      BeanDraft(
        name: 'Journey Bean',
        roastDate: DateTime.now().subtract(const Duration(days: 18)),
        bagSizeGrams: 250,
        remainingGrams: 250,
        price: 600,
      ),
    );
    for (var i = 0; i < 5; i++) {
      await controller.logBrew(
        BrewDraft(
          beanId: beanId,
          brewedAt: DateTime.now().subtract(Duration(days: i)),
          doseGrams: 15,
          yieldGrams: 240,
          waterTempC: 92.0 + i,
          grindSetting: '18',
          rating: 4 + i * 0.2,
          flavourTags: const ['citrus'],
        ),
      );
    }
    final now = DateTime.now();
    await controller.addExtractionReading(
      ExtractionReading(
        id: 0,
        beanId: beanId,
        measuredAt: now,
        doseGrams: 15,
        yieldGrams: 240,
        tdsPercent: 1.3,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await controller.addGrinderSettingLog(
      GrinderSettingLog(
        id: 0,
        beanId: beanId,
        settingLabel: '18',
        settingValue: 18,
        dialedIn: true,
        rating: 4.5,
        loggedAt: now,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await controller.addStorageEvent(
      StorageEvent(
        id: 0,
        beanId: beanId,
        eventType: 'frozen',
        occurredAt: now,
        grams: 60,
        createdAt: now,
      ),
    );
    await controller.addMaintenanceTask(
      MaintenanceTask(
        id: 0,
        title: 'Descale kettle',
        taskType: 'descale',
        intervalDays: 90,
        nextDueAt: now.subtract(const Duration(days: 2)),
        createdAt: now,
        updatedAt: now,
      ),
    );

    // Dose ledger: 250 - 5*15 = 175.
    expect(controller.beanById(beanId)!.remainingGrams, 175);
    // Extraction EY = 1.3*240/15 = 20.8 (ideal).
    final ey = ExtractionCalculator.eyForReading(
      controller.extractionReadings.single,
    );
    expect(ey, closeTo(20.8, 0.01));

    final digest = ReminderDigest.compose(
      preferences: controller.preferences,
      beans: controller.beans,
      brews: controller.brews,
      maintenanceTasks: controller.maintenanceTasks,
      storageEvents: controller.storageEvents,
      wishlistItems: controller.wishlistItems,
    );
    expect(digest.any((i) => i.title == 'Descale kettle'), isTrue);
    expect(ReminderDigest.urgentCount(digest), greaterThanOrEqualTo(1));

    // Full backup carries every slice.
    final exported = await controller.exportFullJson();
    await controller.clearAllData();
    await controller.refresh();
    expect(controller.beans, isEmpty);
    expect(controller.extractionReadings, isEmpty);
    await controller.importFullJson(exported);
    expect(controller.beans.single.name, 'Journey Bean');
    expect(controller.extractionReadings, hasLength(1));
    expect(controller.grinderSettingLogs, hasLength(1));
    expect(controller.storageEvents, hasLength(1));
    expect(controller.maintenanceTasks, hasLength(1));
    expect(controller.brews, hasLength(5));
  });
}
