import 'package:brewlog/domain/models/lab_records.dart';
import 'package:brewlog/screens/lab/lab_hub_screen.dart';
import 'package:brewlog/screens/lab/tasting_screen.dart';
import 'package:flutter_test/flutter_test.dart';

import 'lab_harness.dart';

void main() {
  late LabHarness harness;

  // Create the harness in setUp (real async zone) like every other Lab
  // screen test: constructing the Drift-backed controller inside a
  // testWidgets fake-async body deadlocks harness.refresh().
  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  test('FlavourEntry repository CRUD round-trip', () async {
    final now = DateTime(2026, 12, 26, 10);

    expect(await harness.controller.lab.getAllFlavourEntries(), isEmpty);

    final id = await harness.controller.lab.addFlavourEntry(
      FlavourEntry(
        id: 0,
        category: 'Fruity',
        descriptor: 'Berry',
        intensity: 3.5,
        notes: 'Bright finish',
        tastedAt: now,
        createdAt: now,
        updatedAt: now,
      ),
    );
    var all = await harness.controller.lab.getAllFlavourEntries();
    expect(all.length, 1);
    expect(all.first.descriptor, 'Berry');
    expect(all.first.intensity, 3.5);

    await harness.controller.lab.updateFlavourEntry(
      all.first.copyWith(intensity: 4.5, notes: 'Jammy'),
    );
    all = await harness.controller.lab.getAllFlavourEntries();
    expect(all.first.intensity, 4.5);
    expect(all.first.notes, 'Jammy');

    await harness.controller.lab.deleteFlavourEntry(id);
    expect(await harness.controller.lab.getAllFlavourEntries(), isEmpty);
  });

  testWidgets('TastingScreen shows empty states when no notes exist', (
    tester,
  ) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);

    await tester.pumpWidget(harness.wrap(const TastingScreen()));
    await pumpLabFrames(tester);

    expect(find.text('No flavour notes yet'), findsOneWidget);
    expect(find.text('No palate trends yet'), findsOneWidget);
    expect(find.text('No entries saved'), findsOneWidget);
  });

  testWidgets('TastingScreen saves a flavour entry and updates history', (
    tester,
  ) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);

    await tester.pumpWidget(harness.wrap(const TastingScreen()));
    await pumpLabFrames(tester);

    await tester.tap(find.text('Floral'));
    await tester.pump();
    await tester.tap(find.text('Jasmine'));
    await tester.pump();
    await tester.tap(find.text('Save entry'));
    await pumpLabFrames(tester);

    expect(harness.controller.flavourEntries.length, 1);
    expect(harness.controller.flavourEntries.first.category, 'Floral');
    expect(harness.controller.flavourEntries.first.descriptor, 'Jasmine');
    expect(find.text('Jasmine · Floral'), findsOneWidget);
    expect(find.text('Top descriptors'), findsOneWidget);
  });

  testWidgets('LabHubScreen shows Taste & beans section and live badge', (
    tester,
  ) async {
    harness.setTallSurface(tester);
    final now = DateTime(2026, 12, 26, 10);
    await harness.refresh(tester);

    await tester.runAsync(
      () => harness.controller.addFlavourEntry(
        FlavourEntry(
          id: 0,
          category: 'Sweet',
          descriptor: 'Caramel',
          intensity: 3.0,
          tastedAt: now,
          createdAt: now,
          updatedAt: now,
        ),
      ),
    );

    await tester.pumpWidget(harness.wrap(const LabHubScreen()));
    await pumpLabFrames(tester);

    expect(find.text('TASTE & BEANS'), findsOneWidget);
    expect(find.text('Tasting wheel'), findsOneWidget);
    expect(find.text('1 note'), findsOneWidget);
  });
}
