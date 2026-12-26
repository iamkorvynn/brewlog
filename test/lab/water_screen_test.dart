import 'package:brewlog/domain/models/lab_records.dart';
import 'package:brewlog/screens/lab/lab_hub_screen.dart';
import 'package:brewlog/screens/lab/water_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'lab_harness.dart';

void main() {
  late LabHarness harness;

  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  test('water recipes start empty and CRUD round-trips', () async {
    expect(await harness.controller.lab.getAllWaterRecipes(), isEmpty);
    final now = DateTime(2026, 12, 26, 8);
    final id = await harness.controller.addWaterRecipe(
      WaterRecipe(
        id: 0,
        name: 'SCA Base',
        volumeMl: 1000,
        epsomGrams: 0.098,
        gypsumGrams: 0.048,
        bakingSodaGrams: 0.067,
        calciumChlorideGrams: 0.01,
        magnesiumChlorideGrams: 0.01,
        potassiumBicarbonateGrams: 0.01,
        notes: 'Balanced',
        createdAt: now,
        updatedAt: now,
      ),
    );
    expect(id, greaterThan(0));
    expect(harness.controller.waterRecipes, hasLength(1));

    final saved = harness.controller.waterRecipes.first;
    expect(saved.name, 'SCA Base');
    expect(saved.epsomGrams, closeTo(0.098, 1e-6));

    await harness.controller.updateWaterRecipe(
      saved.copyWith(name: 'SCA Updated', volumeMl: 2000, updatedAt: now),
    );
    expect(harness.controller.waterRecipes.first.name, 'SCA Updated');
    expect(harness.controller.waterRecipes.first.volumeMl, 2000);

    await harness.controller.deleteWaterRecipe(id);
    expect(harness.controller.waterRecipes, isEmpty);
  });

  testWidgets('water screen shows empty state and live mineral math', (
    tester,
  ) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const WaterScreen()));
    await pumpLabFrames(tester);

    expect(find.text('Water recipes'), findsOneWidget);
    expect(find.text('No water recipes yet'), findsOneWidget);

    // Enter Epsom salt (index 2: name, volume, epsom)
    await tester.enterText(find.byType(TextField).at(2), '0.1');
    await pumpLabFrames(tester, count: 10);

    // 0.1g Epsom in 1L -> ~40.6 ppm GH
    expect(find.textContaining('40.6 ppm'), findsWidgets);
  });

  testWidgets('reference target chip fills form without auto-saving', (
    tester,
  ) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const WaterScreen()));
    await pumpLabFrames(tester);

    await tester.tap(find.text('SCA target'));
    await pumpLabFrames(tester, count: 10);

    expect(harness.controller.waterRecipes, isEmpty);
    expect(find.text('Balanced'), findsOneWidget);
    expect(find.text('Ideal buffer'), findsOneWidget);
    expect(find.text('SCA target'), findsWidgets);
  });

  testWidgets('validation rejects blank recipe name', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const WaterScreen()));
    await pumpLabFrames(tester);

    await tester.ensureVisible(find.text('Save recipe'));
    await tester.tap(find.text('Save recipe'));
    await pumpLabFrames(tester);

    expect(find.textContaining('Enter a recipe name'), findsOneWidget);
    expect(harness.controller.waterRecipes, isEmpty);
  });

  testWidgets('save, load into form, scale to volume, and delete recipe', (
    tester,
  ) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const WaterScreen()));
    await pumpLabFrames(tester);

    await tester.tap(find.text('SCA target'));
    await pumpLabFrames(tester, count: 6);
    await tester.enterText(find.byType(TextField).at(0), 'Daily V60');
    await tester.ensureVisible(find.text('Save recipe'));
    await tester.runAsync(() async {
      await tester.tap(find.text('Save recipe'));
      await Future<void>.delayed(const Duration(milliseconds: 80));
    });
    await pumpLabFrames(tester, count: 8);

    expect(harness.controller.waterRecipes, hasLength(1));
    expect(harness.controller.waterRecipes.first.name, 'Daily V60');
    expect(find.text('No water recipes yet'), findsNothing);

    // Scale from 1000 mL to 2000 mL (default scale target is 2000)
    await tester.ensureVisible(find.text('Scale ×2.00'));
    await tester.tap(find.text('Scale ×2.00'));
    await pumpLabFrames(tester, count: 6);
    final volField = tester.widget<TextField>(find.byType(TextField).at(1));
    expect(volField.controller!.text, '2000');

    // Load saved recipe back into form
    await tester.ensureVisible(find.byTooltip('Load Daily V60'));
    await tester.tap(find.byTooltip('Load Daily V60'));
    await pumpLabFrames(tester, count: 6);
    expect(find.text('Update recipe'), findsOneWidget);
    expect(volField.controller!.text, '1000');

    // Delete recipe clears edit state and restores empty state
    await tester.ensureVisible(find.byTooltip('Delete Daily V60'));
    await tester.runAsync(() async {
      await tester.tap(find.byTooltip('Delete Daily V60'));
      await Future<void>.delayed(const Duration(milliseconds: 80));
    });
    await pumpLabFrames(tester, count: 8);
    expect(harness.controller.waterRecipes, isEmpty);
    expect(find.text('No water recipes yet'), findsOneWidget);
  });

  testWidgets('lab hub lists water recipes with live badge count', (
    tester,
  ) async {
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const LabHubScreen()));
    await pumpLabFrames(tester);

    expect(find.text('Water recipes'), findsOneWidget);
    expect(find.text('DIAL IN'), findsOneWidget);
    expect(find.text('1 recipe'), findsNothing);

    final now = DateTime(2026, 12, 26, 10);
    await tester.runAsync(() async {
      await harness.controller.addWaterRecipe(
        WaterRecipe(
          id: 0,
          name: 'Light Filter',
          volumeMl: 1000,
          epsomGrams: 0.08,
          createdAt: now,
          updatedAt: now,
        ),
      );
    });
    await pumpLabFrames(tester);
    expect(find.text('1 recipe'), findsOneWidget);
  });
}
