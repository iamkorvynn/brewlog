import 'package:brewlog/data/brewlog_repository.dart';
import 'package:brewlog/domain/models/lab_records.dart';
import 'package:brewlog/screens/lab/lab_hub_screen.dart';
import 'package:brewlog/screens/lab/storage_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'lab_harness.dart';

void main() {
  late LabHarness harness;
  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  testWidgets('storage screen empty state then bean status', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const StorageScreen()));
    await pumpLabFrames(tester);
    expect(find.text('No active beans'), findsOneWidget);
    expect(find.text('No storage events yet'), findsOneWidget);

    await tester.runAsync(() async {
      await harness.controller.createBean(
        BeanDraft(
          name: 'Huila Pink Bourbon',
          roastDate: DateTime.now().subtract(const Duration(days: 10)),
          bagSizeGrams: 250,
          remainingGrams: 180,
        ),
      );
    });
    await pumpLabFrames(tester, count: 8);
    expect(find.text('Huila Pink Bourbon'), findsWidgets);
    expect(find.textContaining('Peak window'), findsOneWidget);
  });

  test('storage event CRUD cascades with bean delete', () async {
    final beanId = await harness.controller.createBean(
      const BeanDraft(name: 'Bean', bagSizeGrams: 250, remainingGrams: 250),
    );
    final now = DateTime(2026, 12, 26);
    await harness.controller.addStorageEvent(
      StorageEvent(
        id: 0,
        beanId: beanId,
        eventType: 'frozen',
        occurredAt: now,
        grams: 100,
        createdAt: now,
      ),
    );
    expect(harness.controller.storageEvents, hasLength(1));
    await harness.controller.deleteBean(beanId);
    await harness.controller.refreshLab();
    expect(harness.controller.storageEvents, isEmpty);
  });

  testWidgets('hub lists freshness and storage', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const LabHubScreen()));
    await pumpLabFrames(tester);
    expect(find.text('Freshness & storage'), findsOneWidget);
    expect(find.text('TASTE & BEANS'), findsOneWidget);
  });
}
