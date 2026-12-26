import 'package:brewlog/data/brewlog_repository.dart';
import 'package:brewlog/screens/lab/forecast_screen.dart';
import 'package:brewlog/screens/lab/lab_hub_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'lab_harness.dart';

void main() {
  late LabHarness harness;
  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  testWidgets('forecast empty state, then bean forecast', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const ForecastScreen()));
    await pumpLabFrames(tester);
    expect(find.text('No active beans'), findsOneWidget);

    await tester.runAsync(() async {
      final beanId = await harness.controller.createBean(
        const BeanDraft(
          name: 'Forecast Bean',
          bagSizeGrams: 250,
          remainingGrams: 120,
        ),
      );
      for (var i = 0; i < 7; i++) {
        await harness.controller.logBrew(
          BrewDraft(
            beanId: beanId,
            brewedAt: DateTime.now().subtract(Duration(days: i)),
            doseGrams: 15,
            yieldGrams: 240,
          ),
        );
      }
    });
    await pumpLabFrames(tester, count: 8);
    expect(find.text('Forecast Bean'), findsOneWidget);
    expect(find.textContaining('g/day'), findsWidgets);
    expect(find.textContaining('reorder by'), findsOneWidget);
  });

  testWidgets('hub lists reorder forecast under Plan & care', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const LabHubScreen()));
    await pumpLabFrames(tester);
    expect(find.text('PLAN & CARE'), findsOneWidget);
    expect(find.text('Reorder forecast'), findsOneWidget);
  });
}
