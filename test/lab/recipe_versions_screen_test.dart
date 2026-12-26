import 'package:brewlog/data/brewlog_repository.dart';
import 'package:brewlog/screens/lab/lab_hub_screen.dart';
import 'package:brewlog/screens/lab/recipe_versions_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'lab_harness.dart';

void main() {
  late LabHarness harness;
  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  testWidgets('versions screen empty, snapshot, experiment save', (
    tester,
  ) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.runAsync(() async {
      await harness.controller.createRecipe(
        const RecipeDraft(name: 'House V60', doseGrams: 15, yieldGrams: 250),
      );
    });
    await tester.pumpWidget(harness.wrap(const RecipeVersionsScreen()));
    await pumpLabFrames(tester);
    expect(find.text('No versions saved'), findsOneWidget);
    expect(find.text('No experiments yet'), findsOneWidget);

    await tester.ensureVisible(find.text('Snapshot current recipe'));
    await tester.runAsync(() async {
      await tester.tap(find.text('Snapshot current recipe'));
      await Future<void>.delayed(const Duration(milliseconds: 80));
    });
    await pumpLabFrames(tester, count: 8);
    expect(harness.controller.recipeVersions, hasLength(1));
    expect(find.textContaining('v1 ·'), findsOneWidget);

    // Experiment form fields are the last text fields on screen.
    final fields = find.byType(TextField);
    await tester.enterText(fields.at(1), 'Bloom test');
    await tester.enterText(fields.at(2), 'Bloom time');
    await tester.enterText(fields.at(3), '30s bloom');
    await tester.enterText(fields.at(4), '60s bloom');
    await pumpLabFrames(tester);
    await tester.ensureVisible(find.text('Save experiment'));
    await tester.runAsync(() async {
      await tester.tap(find.text('Save experiment'));
      await Future<void>.delayed(const Duration(milliseconds: 80));
    });
    await pumpLabFrames(tester, count: 8);
    expect(harness.controller.experimentNotes, hasLength(1));
    expect(find.text('Bloom test'), findsWidgets);
  });

  testWidgets('hub lists versions and experiments', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const LabHubScreen()));
    await pumpLabFrames(tester);
    expect(find.text('Versions & experiments'), findsOneWidget);
  });
}
