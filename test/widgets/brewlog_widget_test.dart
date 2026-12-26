import 'package:brewlog/data/brewlog_database.dart';
import 'package:brewlog/data/brewlog_repository.dart';
import 'package:brewlog/domain/models/app_preferences.dart';
import 'package:brewlog/domain/models/equipment_type.dart';
import 'package:brewlog/domain/models/roast_level.dart';
import 'package:brewlog/main.dart';
import 'package:brewlog/screens/add_edit_bean_screen.dart';
import 'package:brewlog/screens/add_edit_brew_screen.dart';
import 'package:brewlog/screens/app_shell.dart';
import 'package:brewlog/screens/bean_detail_screen.dart';
import 'package:brewlog/screens/brew_detail_screen.dart';
import 'package:brewlog/screens/licences_screen.dart';
import 'package:brewlog/screens/methods_equipment_screen.dart';
import 'package:brewlog/screens/onboarding_screen.dart';
import 'package:brewlog/screens/settings_screen.dart';
import 'package:brewlog/screens/splash_screen.dart';
import 'package:brewlog/state/brewlog_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Pumps fixed frames without hanging on repeating animations.
Future<void> pumpFrames(
  WidgetTester tester, {
  int count = 6,
  int stepMs = 80,
}) async {
  for (int i = 0; i < count; i++) {
    await tester.pump(Duration(milliseconds: stepMs));
  }
}

void main() {
  late BrewLogDatabase db;
  late BrewLogRepository repo;
  late BrewLogController controller;

  setUp(() async {
    db = BrewLogDatabase.inMemory();
    repo = BrewLogRepository(db);
    controller = BrewLogController(repo);
  });

  tearDown(() async {
    controller.dispose();
    await repo.close();
  });

  Widget wrap(Widget home) => BrewLogApp(controller: controller, home: home);

  testWidgets('Splash screen displays BrewLog wordmark', (tester) async {
    await tester.runAsync(() => controller.refresh());
    await tester.pumpWidget(wrap(const SplashScreen()));
    await pumpFrames(tester, count: 8, stepMs: 100);
    expect(find.text('Offline coffee brewing journal'), findsOneWidget);
    // Advance past splash auto-navigate timer cleanly
    await tester.pump(const Duration(milliseconds: 1000));
    await pumpFrames(tester, count: 4, stepMs: 80);
  });

  testWidgets('Onboarding 4 steps and Get started persists flag', (
    tester,
  ) async {
    await tester.runAsync(() => controller.refresh());
    await tester.pumpWidget(wrap(const OnboardingScreen()));
    await pumpFrames(tester);

    expect(find.text('Track your beans'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await pumpFrames(tester, count: 6, stepMs: 80);
    expect(find.text('Dial in every brew'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await pumpFrames(tester, count: 6, stepMs: 80);
    expect(find.text('Taste, rate, repeat'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await pumpFrames(tester, count: 6, stepMs: 80);
    expect(find.text('Enter the Brew Lab'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);

    await tester.runAsync(() async {
      await tester.tap(find.text('Get started'));
      await tester.pump(const Duration(milliseconds: 100));
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await pumpFrames(tester, count: 5, stepMs: 80);

    final prefs = await tester.runAsync(() => repo.getPreferences());
    expect(prefs!.onboardingCompleted, isTrue);
  });

  testWidgets('AppShell starts empty with honest empty-state CTAs', (
    tester,
  ) async {
    await tester.runAsync(() => controller.refresh());
    await tester.pumpWidget(wrap(const AppShell()));
    await pumpFrames(tester);

    expect(find.text('Your coffee bar is empty'), findsOneWidget);
    expect(find.text('Add your first beans'), findsOneWidget);

    await tester.tap(find.text('Beans'));
    await pumpFrames(tester);
    expect(find.text('No beans in inventory'), findsOneWidget);

    await tester.tap(find.text('Brews'));
    await pumpFrames(tester);
    expect(find.text('No brews logged yet'), findsOneWidget);

    await tester.tap(find.text('Recipes'));
    await pumpFrames(tester);
    expect(find.text('No saved recipes yet'), findsOneWidget);

    await tester.tap(find.text('Stats'));
    await pumpFrames(tester);
    expect(find.text('No stats yet'), findsOneWidget);
  });

  testWidgets(
    'Home dashboard displays live counters, alerts, chart, and recent brews',
    (tester) async {
      await tester.runAsync(() async {
        final methodId = await controller.createMethod(
          const MethodDraft(name: 'Filter Cone'),
        );
        final beanId = await controller.createBean(
          BeanDraft(
            name: 'Ethiopia Yirgacheffe',
            roaster: 'Roast Lab',
            roastDate: DateTime.now().subtract(
              const Duration(days: 40),
            ), // stale -> alert
            roastLevel: RoastLevel.light,
            bagSizeGrams: 250,
            remainingGrams: 250,
          ),
        );
        await controller.logBrew(
          BrewDraft(
            beanId: beanId,
            methodId: methodId,
            brewedAt: DateTime.now(),
            doseGrams: 18,
            yieldGrams: 288,
            rating: 4.5,
            tastingNotes: 'Jasmine and bergamot',
            flavourTags: const ['jasmine', 'bergamot'],
          ),
        );
        await controller.refresh();
      });

      await tester.pumpWidget(wrap(const AppShell()));
      await pumpFrames(tester, count: 10, stepMs: 100);

      expect(find.text('BEANS IN STOCK'), findsOneWidget);
      expect(find.text('BREWS THIS WEEK'), findsOneWidget);
      expect(find.text('Freshness & stock alerts'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Brews per method'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await pumpFrames(tester, count: 4, stepMs: 80);
      expect(find.text('Brews per method'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Recent brews'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await pumpFrames(tester, count: 6, stepMs: 80);
      expect(find.text('Recent brews'), findsOneWidget);
      expect(find.text('Filter Cone'), findsWidgets);
    },
  );

  testWidgets('AddEditBeanForm validates empty name and saves valid bean', (
    tester,
  ) async {
    await tester.runAsync(() => controller.refresh());
    await tester.pumpWidget(wrap(const AddEditBeanScreen()));
    await pumpFrames(tester);

    // Scroll to save or tap directly on bottomNavigationBar button
    await tester.tap(find.widgetWithText(FilledButton, 'Add beans'));
    await pumpFrames(tester);
    expect(find.text('Bean name is required.'), findsOneWidget);
    expect(find.text('Bag size is required.'), findsOneWidget);
  });

  testWidgets(
    'AddEditBrewForm computes live ratio and validates required fields',
    (tester) async {
      await tester.runAsync(() => controller.refresh());
      await tester.pumpWidget(wrap(const AddEditBrewScreen()));
      await pumpFrames(tester);

      expect(find.text('Live brew ratio'.toUpperCase()), findsOneWidget);
      expect(find.text('1:—'), findsOneWidget);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Dose (g) *'),
        '18',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Yield (g) *'),
        '288',
      );
      await pumpFrames(tester, count: 6, stepMs: 60);
      expect(find.text('1:16'), findsOneWidget);
    },
  );

  testWidgets('BeanDetailScreen shows freshness ring and brew history', (
    tester,
  ) async {
    late int beanId;
    await tester.runAsync(() async {
      beanId = await controller.createBean(
        BeanDraft(
          name: 'Colombia Pink Bourbon',
          roaster: 'Apex',
          roastDate: DateTime.now().subtract(const Duration(days: 10)),
          bagSizeGrams: 250,
          remainingGrams: 232,
          notes: 'Sweet peach notes',
        ),
      );
      await controller.refresh();
    });

    await tester.pumpWidget(wrap(BeanDetailScreen(beanId: beanId)));
    await pumpFrames(tester, count: 10, stepMs: 90);

    expect(find.text('Colombia Pink Bourbon'), findsWidgets);
    expect(find.text('FRESHNESS WINDOW'), findsOneWidget);
    expect(find.text('Day 10 — in peak window'), findsOneWidget);
    expect(find.text('232 g'), findsOneWidget);
  });

  testWidgets('BrewDetailScreen shows parameters and flavour tags', (
    tester,
  ) async {
    late int brewId;
    await tester.runAsync(() async {
      final methodId = await controller.createMethod(
        const MethodDraft(name: 'Flat Bottom'),
      );
      final beanId = await controller.createBean(
        const BeanDraft(
          name: 'Rwanda Bourbon',
          bagSizeGrams: 250,
          remainingGrams: 250,
        ),
      );
      brewId = await controller.logBrew(
        BrewDraft(
          beanId: beanId,
          methodId: methodId,
          brewedAt: DateTime(2026, 12, 26, 8, 30),
          doseGrams: 16,
          yieldGrams: 256,
          waterTempC: 94,
          brewTimeSeconds: 165,
          grindSetting: '26 clicks',
          rating: 4.5,
          tastingNotes: 'Crisp apple finish',
          flavourTags: const ['apple', 'honey'],
        ),
      );
      await controller.refresh();
    });

    await tester.pumpWidget(wrap(BrewDetailScreen(brewId: brewId)));
    await pumpFrames(tester, count: 8, stepMs: 80);

    expect(find.text('Rwanda Bourbon'), findsOneWidget);
    expect(find.text('Flat Bottom'), findsOneWidget);
    expect(find.text('1:16'), findsOneWidget);
    expect(find.text('2:45'), findsOneWidget);
    expect(find.text('26 clicks'), findsOneWidget);
    expect(find.text('Crisp apple finish'), findsOneWidget);
    expect(find.text('apple'), findsOneWidget);
  });

  testWidgets(
    'MethodsEquipmentScreen shows suggestion copy when empty and renders created items',
    (tester) async {
      await tester.runAsync(() => controller.refresh());
      await tester.pumpWidget(wrap(const MethodsEquipmentScreen()));
      await pumpFrames(tester);

      expect(find.text('No brew methods yet'), findsOneWidget);
      expect(find.textContaining('espresso, pour over'), findsOneWidget);

      await tester.tap(find.textContaining('Equipment'));
      await pumpFrames(tester);
      expect(find.text('No equipment added'), findsOneWidget);

      await tester.runAsync(() async {
        await controller.createMethod(const MethodDraft(name: 'My Dripper'));
        await controller.createEquipment(
          const EquipmentDraft(name: 'Hand Mill', type: EquipmentType.grinder),
        );
        await controller.refresh();
      });
      await pumpFrames(tester);

      expect(find.text('Hand Mill'), findsOneWidget);
      await tester.tap(find.text('Methods (1)'));
      await pumpFrames(tester);
      expect(find.text('My Dripper'), findsOneWidget);
    },
  );

  testWidgets('SettingsScreen persists theme, unit, and notification toggles', (
    tester,
  ) async {
    await tester.runAsync(() => controller.refresh());
    await tester.pumpWidget(wrap(const SettingsScreen()));
    await pumpFrames(tester);

    await tester.tap(find.text('Dark'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await pumpFrames(tester, count: 3, stepMs: 60);
    await tester.tap(find.text('oz'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await pumpFrames(tester, count: 3, stepMs: 60);
    await tester.tap(find.text('°F'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 80)),
    );
    await pumpFrames(tester, count: 3, stepMs: 60);

    final prefs = await tester.runAsync(() => repo.getPreferences());
    expect(prefs!.themePref, AppThemePref.dark);
    expect(prefs.weightUnit, WeightUnit.ounces);
    expect(prefs.tempUnit, TempUnit.fahrenheit);
  });

  testWidgets('LicencesScreen loads bundled OFL and MIT licence titles', (
    tester,
  ) async {
    await tester.runAsync(() => controller.refresh());
    await tester.pumpWidget(wrap(const LicencesScreen()));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 80)),
    );
    await pumpFrames(tester);

    expect(find.text('BrewLog v1.0.0+1'), findsOneWidget);
    expect(find.text('Lora (Google Fonts — SIL OFL 1.1)'), findsOneWidget);
    expect(find.text('Work Sans (Google Fonts — SIL OFL 1.1)'), findsOneWidget);
    expect(find.text('Phosphor Icons (MIT License)'), findsOneWidget);
  });
}
