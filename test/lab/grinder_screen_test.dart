import 'package:brewlog/data/brewlog_repository.dart';
import 'package:brewlog/domain/models/equipment_type.dart';
import 'package:brewlog/domain/models/lab_records.dart';
import 'package:brewlog/screens/lab/grinder_screen.dart';
import 'package:brewlog/screens/lab/lab_hub_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'lab_harness.dart';

void main() {
  late LabHarness harness;

  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  test('grinder setting logs start empty and CRUD round-trips', () async {
    expect(await harness.controller.lab.getAllGrinderSettingLogs(), isEmpty);
    final now = DateTime(2026, 12, 26, 9);
    final id = await harness.controller.addGrinderSettingLog(
      GrinderSettingLog(
        id: 0,
        settingLabel: '2+3 clicks',
        settingValue: 23,
        dialedIn: false,
        rating: 4.0,
        notes: 'Balanced',
        loggedAt: now,
        createdAt: now,
        updatedAt: now,
      ),
    );
    expect(id, greaterThan(0));
    expect(harness.controller.grinderSettingLogs, hasLength(1));
    expect(harness.controller.grinderSettingLogs.first.dialedIn, isFalse);

    final saved = harness.controller.grinderSettingLogs.first;
    await harness.controller.updateGrinderSettingLog(
      saved.copyWith(dialedIn: true, rating: 4.5, updatedAt: now),
    );
    expect(harness.controller.grinderSettingLogs.first.dialedIn, isTrue);
    expect(harness.controller.grinderSettingLogs.first.rating, 4.5);

    await harness.controller.deleteGrinderSettingLog(id);
    expect(harness.controller.grinderSettingLogs, isEmpty);
  });

  testWidgets('grinder screen shows empty states and live parsed preview', (
    tester,
  ) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const GrinderScreen()));
    await pumpLabFrames(tester);

    expect(find.text('Grinder settings'), findsOneWidget);
    expect(find.text('No best settings yet'), findsOneWidget);
    expect(find.text('No grinder logs yet'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), '2+3 clicks');
    await pumpLabFrames(tester, count: 6);
    expect(find.text('Numeric position: 23'), findsOneWidget);
  });

  testWidgets('form validation catches blank setting label', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const GrinderScreen()));
    await pumpLabFrames(tester);

    await tester.ensureVisible(find.text('Save setting'));
    await tester.tap(find.text('Save setting'));
    await pumpLabFrames(tester);
    expect(
      find.textContaining('Enter a grinder setting label'),
      findsOneWidget,
    );
    expect(harness.controller.grinderSettingLogs, isEmpty);
  });

  testWidgets('saving a linked dialed-in setting updates history and best', (
    tester,
  ) async {
    harness.setTallSurface(tester);
    late int beanId;
    late int methodId;
    late int grinderId;
    await tester.runAsync(() async {
      beanId = await harness.controller.createBean(
        const BeanDraft(
          name: 'Ethiopia Worka',
          bagSizeGrams: 250,
          remainingGrams: 250,
        ),
      );
      methodId = await harness.controller.createMethod(
        const MethodDraft(name: 'V60'),
      );
      grinderId = await harness.controller.createEquipment(
        const EquipmentDraft(name: 'ZP6 Special', type: EquipmentType.grinder),
      );
    });
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const GrinderScreen()));
    await pumpLabFrames(tester);

    await tester.enterText(find.byType(TextField).at(0), '18.5');
    await tester.enterText(find.byType(TextField).at(2), 'Bright citrus');

    // Select bean, method, equipment dropdowns.
    await tester.tap(find.byType(DropdownButtonFormField<int?>).at(0));
    await pumpLabFrames(tester);
    await tester.tap(find.text('Ethiopia Worka').last);
    await pumpLabFrames(tester);

    await tester.tap(find.byType(DropdownButtonFormField<int?>).at(1));
    await pumpLabFrames(tester);
    await tester.tap(find.text('V60').last);
    await pumpLabFrames(tester);

    await tester.tap(find.byType(DropdownButtonFormField<int?>).at(2));
    await pumpLabFrames(tester);
    await tester.tap(find.text('ZP6 Special').last);
    await pumpLabFrames(tester);

    // Toggle dialed-in switch and step rating up from 3.0 to 4.0.
    await tester.tap(find.byType(Switch));
    await pumpLabFrames(tester);
    await tester.tap(find.byTooltip('Increase rating'));
    await pumpLabFrames(tester);
    await tester.tap(find.byTooltip('Increase rating'));
    await pumpLabFrames(tester);

    await tester.ensureVisible(find.text('Save setting'));
    await tester.runAsync(() async {
      await tester.tap(find.text('Save setting'));
      await Future<void>.delayed(const Duration(milliseconds: 80));
    });
    await pumpLabFrames(tester, count: 8);

    expect(harness.controller.grinderSettingLogs, hasLength(1));
    final saved = harness.controller.grinderSettingLogs.first;
    expect(saved.beanId, beanId);
    expect(saved.methodId, methodId);
    expect(saved.equipmentId, grinderId);
    expect(saved.settingLabel, '18.5');
    expect(saved.settingValue, closeTo(18.5, 1e-6));
    expect(saved.dialedIn, isTrue);
    expect(saved.rating, closeTo(4.0, 1e-6));
    expect(saved.notes, 'Bright citrus');

    expect(find.text('Ethiopia Worka · V60 — 18.5'), findsOneWidget);
    expect(find.text('Average rating by setting'), findsOneWidget);
    expect(find.text('18.5'), findsWidgets);
  });

  testWidgets('history tile toggles dialed-in and deletes a log', (
    tester,
  ) async {
    harness.setTallSurface(tester);
    final now = DateTime(2026, 12, 26, 9);
    await tester.runAsync(() async {
      await harness.controller.addGrinderSettingLog(
        GrinderSettingLog(
          id: 0,
          settingLabel: '16.0',
          settingValue: 16.0,
          dialedIn: false,
          rating: 3.5,
          loggedAt: now,
          createdAt: now,
          updatedAt: now,
        ),
      );
    });
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const GrinderScreen()));
    await pumpLabFrames(tester);

    await tester.ensureVisible(find.byTooltip('Mark dialed in'));
    await tester.runAsync(() async {
      await tester.tap(find.byTooltip('Mark dialed in'));
      await Future<void>.delayed(const Duration(milliseconds: 80));
    });
    await pumpLabFrames(tester, count: 6);
    expect(harness.controller.grinderSettingLogs.first.dialedIn, isTrue);

    await tester.ensureVisible(find.byTooltip('Delete 16.0'));
    await tester.runAsync(() async {
      await tester.tap(find.byTooltip('Delete 16.0'));
      await Future<void>.delayed(const Duration(milliseconds: 80));
    });
    await pumpLabFrames(tester, count: 6);
    expect(harness.controller.grinderSettingLogs, isEmpty);
    expect(find.text('No grinder logs yet'), findsOneWidget);
  });

  testWidgets('lab hub lists grinder settings with live badge count', (
    tester,
  ) async {
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const LabHubScreen()));
    await pumpLabFrames(tester);
    expect(find.text('Grinder settings'), findsOneWidget);
    expect(find.text('DIAL IN'), findsOneWidget);
    expect(find.text('1 log'), findsNothing);

    final now = DateTime(2026, 12, 26, 10);
    await tester.runAsync(() async {
      await harness.controller.addGrinderSettingLog(
        GrinderSettingLog(
          id: 0,
          settingLabel: '19',
          settingValue: 19,
          loggedAt: now,
          createdAt: now,
          updatedAt: now,
        ),
      );
    });
    await pumpLabFrames(tester);
    expect(find.text('1 log'), findsOneWidget);
  });
}
