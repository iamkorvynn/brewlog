import 'package:brewlog/domain/models/lab_records.dart';
import 'package:brewlog/screens/lab/lab_hub_screen.dart';
import 'package:brewlog/screens/lab/timer_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'lab_harness.dart';

void main() {
  late LabHarness harness;
  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  test('timer step and lap CRUD round-trips', () async {
    final now = DateTime(2026, 12, 26);
    final stepId = await harness.controller.addTimerStep(
      TimerStep(
        id: 0,
        title: 'Bloom',
        durationSeconds: 45,
        sortOrder: 0,
        createdAt: now,
        updatedAt: now,
      ),
    );
    expect(harness.controller.timerSteps, hasLength(1));
    final lapId = await harness.controller.addTimerLap(
      TimerLap(
        id: 0,
        sessionLabel: 'Brew test',
        stepTitle: 'Bloom',
        splitSeconds: 45,
        totalSeconds: 45,
        recordedAt: now,
        createdAt: now,
      ),
    );
    expect(harness.controller.timerLaps, hasLength(1));
    await harness.controller.deleteTimerLap(lapId);
    await harness.controller.deleteTimerStep(stepId);
    expect(harness.controller.timerSteps, isEmpty);
    expect(harness.controller.timerLaps, isEmpty);
  });

  testWidgets('timer screen empty states and adding a step', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const TimerScreen()));
    await pumpLabFrames(tester);
    expect(find.text('No steps yet'), findsOneWidget);
    expect(find.text('No laps saved'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'Bloom');
    await tester.enterText(find.byType(TextField).at(1), '0:45');
    await pumpLabFrames(tester);
    await tester.ensureVisible(find.text('Add step'));
    await tester.runAsync(() async {
      await tester.tap(find.text('Add step'));
      await Future<void>.delayed(const Duration(milliseconds: 80));
    });
    await pumpLabFrames(tester, count: 8);
    expect(harness.controller.timerSteps, hasLength(1));
    expect(find.textContaining('1. Bloom'), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);
  });

  testWidgets('hub lists guided timer', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const LabHubScreen()));
    await pumpLabFrames(tester);
    expect(find.text('Guided brew timer'), findsOneWidget);
  });
}
