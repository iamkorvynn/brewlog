import 'package:brewlog/screens/lab/digest_screen.dart';
import 'package:brewlog/screens/lab/lab_hub_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'lab_harness.dart';

void main() {
  late LabHarness harness;
  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  testWidgets('digest screen quiet state and preference toggle', (
    tester,
  ) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const DigestScreen()));
    await pumpLabFrames(tester);
    expect(find.text('All quiet'), findsOneWidget);
    expect(find.textContaining('all quiet'), findsWidgets);

    await tester.runAsync(() async {
      await tester.tap(find.byType(SwitchListTile));
      await Future<void>.delayed(const Duration(milliseconds: 80));
    });
    await pumpLabFrames(tester, count: 8);
    expect(harness.controller.preferences.digestEnabled, isTrue);
    final prefs = await tester.runAsync(() => harness.repo.getPreferences());
    expect(prefs!.digestEnabled, isTrue);
  });

  testWidgets('hub lists reminder digest', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const LabHubScreen()));
    await pumpLabFrames(tester);
    expect(find.text('Reminder digest'), findsOneWidget);
  });
}
