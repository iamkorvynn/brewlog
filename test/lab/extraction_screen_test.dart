import 'package:brewlog/domain/models/lab_records.dart';
import 'package:brewlog/screens/lab/extraction_screen.dart';
import 'package:brewlog/screens/lab/lab_hub_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'lab_harness.dart';

void main() {
  late LabHarness harness;

  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  test('lab tables start empty and CRUD round-trips', () async {
    expect(await harness.controller.lab.getAllExtractionReadings(), isEmpty);
    final now = DateTime(2026, 12, 26, 9);
    final id = await harness.controller.addExtractionReading(
      ExtractionReading(
        id: 0,
        measuredAt: now,
        doseGrams: 15,
        yieldGrams: 250,
        tdsPercent: 1.2,
        createdAt: now,
        updatedAt: now,
      ),
    );
    expect(id, greaterThan(0));
    expect(harness.controller.extractionReadings, hasLength(1));
    await harness.controller.deleteExtractionReading(id);
    expect(harness.controller.extractionReadings, isEmpty);
  });

  testWidgets('extraction screen shows empty history and live EY', (
    tester,
  ) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const ExtractionScreen()));
    await pumpLabFrames(tester);
    expect(find.text('Extraction & yield'), findsWidgets);
    expect(find.text('No readings yet'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), '15');
    await tester.enterText(find.byType(TextField).at(1), '250');
    await tester.enterText(find.byType(TextField).at(2), '1.2');
    await pumpLabFrames(tester, count: 8);
    expect(find.textContaining('Ideal box'), findsOneWidget);
  });

  testWidgets('saving a reading adds it to history', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const ExtractionScreen()));
    await pumpLabFrames(tester);
    await tester.enterText(find.byType(TextField).at(0), '18');
    await tester.enterText(find.byType(TextField).at(1), '36');
    await tester.enterText(find.byType(TextField).at(2), '10');
    await pumpLabFrames(tester);
    await tester.ensureVisible(find.text('Save reading'));
    await tester.runAsync(() async {
      await tester.tap(find.text('Save reading'));
      await Future<void>.delayed(const Duration(milliseconds: 80));
    });
    await pumpLabFrames(tester, count: 8);
    expect(harness.controller.extractionReadings, hasLength(1));
    expect(find.textContaining('20.0% EY'), findsWidgets);
  });

  testWidgets('lab hub lists extraction module', (tester) async {
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const LabHubScreen()));
    await pumpLabFrames(tester);
    expect(find.text('Brew Lab'), findsOneWidget);
    expect(find.text('Extraction & yield'), findsOneWidget);
    expect(find.text('DIAL IN'), findsOneWidget);
  });
}
