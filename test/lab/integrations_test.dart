import 'package:brewlog/data/brewlog_repository.dart';
import 'package:brewlog/domain/models/lab_records.dart';
import 'package:brewlog/screens/bean_detail_screen.dart';
import 'package:brewlog/screens/home_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'lab_harness.dart';

void main() {
  late LabHarness harness;
  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  testWidgets('home shows digest card and lab quick actions', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.runAsync(() async {
      await harness.controller.createBean(
        BeanDraft(
          name: 'Home Bean',
          roastDate: DateTime.now().subtract(const Duration(days: 18)),
          bagSizeGrams: 250,
          remainingGrams: 200,
        ),
      );
      final now = DateTime.now();
      await harness.controller.addMaintenanceTask(
        MaintenanceTask(
          id: 0,
          title: 'Descale kettle',
          taskType: 'descale',
          intervalDays: 90,
          nextDueAt: now.subtract(const Duration(days: 1)),
          createdAt: now,
          updatedAt: now,
        ),
      );
    });
    await tester.pumpWidget(harness.wrap(HomeScreen(onJumpToTab: (_) {})));
    await pumpLabFrames(tester, count: 8);
    expect(find.textContaining('need attention'), findsOneWidget);
    expect(find.text('Timer'), findsOneWidget);
    expect(find.text('Extraction'), findsOneWidget);
    expect(find.text('Forecast'), findsOneWidget);
  });

  testWidgets('bean detail shows lab insights and freeze action', (
    tester,
  ) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    late int beanId;
    await tester.runAsync(() async {
      beanId = await harness.controller.createBean(
        BeanDraft(
          name: 'Insight Bean',
          roastDate: DateTime.now().subtract(const Duration(days: 10)),
          bagSizeGrams: 250,
          remainingGrams: 200,
          price: 500,
        ),
      );
    });
    await tester.pumpWidget(harness.wrap(BeanDetailScreen(beanId: beanId)));
    await pumpLabFrames(tester, count: 8);
    expect(find.text('Lab insights'), findsOneWidget);
    expect(find.text('Log freeze'), findsOneWidget);

    await tester.ensureVisible(find.text('Log freeze'));
    await tester.runAsync(() async {
      await tester.tap(find.text('Log freeze'));
      await Future<void>.delayed(const Duration(milliseconds: 80));
    });
    await pumpLabFrames(tester, count: 8);
    expect(harness.controller.storageEvents, hasLength(1));
    expect(find.text('Log thaw'), findsOneWidget);
  });
}
