import 'package:brewlog/data/brewlog_repository.dart';
import 'package:brewlog/screens/lab/cost_screen.dart';
import 'package:brewlog/screens/lab/lab_hub_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'lab_harness.dart';

void main() {
  late LabHarness harness;
  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  testWidgets('cost screen empty then priced breakdown', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const CostScreen()));
    await pumpLabFrames(tester);
    expect(find.text('No priced cups yet'), findsOneWidget);

    await tester.runAsync(() async {
      final beanId = await harness.controller.createBean(
        const BeanDraft(
          name: 'Priced Bean',
          bagSizeGrams: 250,
          remainingGrams: 250,
          price: 500,
        ),
      );
      await harness.controller.logBrew(
        BrewDraft(
          beanId: beanId,
          brewedAt: DateTime.now(),
          doseGrams: 15,
          yieldGrams: 240,
        ),
      );
    });
    await pumpLabFrames(tester, count: 8);
    expect(find.text('Priced Bean'), findsOneWidget);
    expect(find.textContaining('₹30.00/cup'), findsWidgets);
  });

  testWidgets('hub lists cost per cup', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const LabHubScreen()));
    await pumpLabFrames(tester);
    expect(find.text('INSIGHTS & DATA'), findsOneWidget);
    expect(find.text('Cost per cup'), findsOneWidget);
  });
}
