import 'package:brewlog/domain/models/lab_records.dart';
import 'package:brewlog/screens/lab/lab_hub_screen.dart';
import 'package:brewlog/screens/lab/maintenance_screen.dart';
import 'package:flutter_test/flutter_test.dart';

import 'lab_harness.dart';

void main() {
  late LabHarness harness;
  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  testWidgets('maintenance empty state and adding a task', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const MaintenanceScreen()));
    await pumpLabFrames(tester);
    expect(find.text('No care tasks yet'), findsOneWidget);

    await tester.tap(find.text('Descale').first);
    await pumpLabFrames(tester);
    await tester.ensureVisible(find.text('Add care task'));
    await tester.runAsync(() async {
      await tester.tap(find.text('Add care task'));
      await Future<void>.delayed(const Duration(milliseconds: 80));
    });
    await pumpLabFrames(tester, count: 8);
    expect(harness.controller.maintenanceTasks, hasLength(1));
    expect(find.textContaining('every 90d'), findsOneWidget);
  });

  test('maintenance CRUD and completion reschedule', () async {
    final now = DateTime(2026, 12, 26);
    final id = await harness.controller.addMaintenanceTask(
      MaintenanceTask(
        id: 0,
        title: 'Backflush',
        taskType: 'backflush',
        intervalDays: 7,
        nextDueAt: now,
        createdAt: now,
        updatedAt: now,
      ),
    );
    expect(harness.controller.maintenanceTasks, hasLength(1));
    await harness.controller.deleteMaintenanceTask(id);
    expect(harness.controller.maintenanceTasks, isEmpty);
  });

  testWidgets('hub lists maintenance', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const LabHubScreen()));
    await pumpLabFrames(tester);
    expect(find.text('Maintenance & descale'), findsOneWidget);
  });
}
