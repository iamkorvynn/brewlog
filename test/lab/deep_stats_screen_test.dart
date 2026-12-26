import 'package:brewlog/data/brewlog_repository.dart';
import 'package:brewlog/screens/lab/deep_stats_screen.dart';
import 'package:brewlog/screens/lab/lab_hub_screen.dart';
import 'package:flutter_test/flutter_test.dart';

import 'lab_harness.dart';

void main() {
  late LabHarness harness;
  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  testWidgets('deep stats empty state then correlations', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const DeepStatsScreen()));
    await pumpLabFrames(tester);
    expect(find.text('Rate a few brews first'), findsOneWidget);

    await tester.runAsync(() async {
      for (var i = 0; i < 6; i++) {
        await harness.controller.logBrew(
          BrewDraft(
            brewedAt: DateTime.now().subtract(Duration(days: i)),
            doseGrams: 15,
            yieldGrams: 240,
            waterTempC: 88.0 + i,
            rating: 2.5 + i * 0.5,
          ),
        );
      }
    });
    await pumpLabFrames(tester, count: 8);
    expect(find.text('Water temp °C'), findsWidgets);
    expect(find.textContaining('Correlation is not causation'), findsOneWidget);
  });

  testWidgets('hub lists deep stats', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const LabHubScreen()));
    await pumpLabFrames(tester);
    expect(find.text('Deep stats'), findsOneWidget);
  });
}
