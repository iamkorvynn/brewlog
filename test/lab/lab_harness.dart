import 'package:brewlog/data/brewlog_database.dart';
import 'package:brewlog/data/brewlog_repository.dart';
import 'package:brewlog/main.dart';
import 'package:brewlog/state/brewlog_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Shared harness for BrewLog Lab widget/repository tests: an in-memory
/// Drift database, repository, and controller wired like the real app.
class LabHarness {
  LabHarness() {
    db = BrewLogDatabase.inMemory();
    repo = BrewLogRepository(db);
    controller = BrewLogController(repo);
  }

  late final BrewLogDatabase db;
  late final BrewLogRepository repo;
  late final BrewLogController controller;

  Widget wrap(Widget home) => BrewLogApp(controller: controller, home: home);

  /// Tall surface so full lab forms build without lazy-list scrolling.
  void setTallSurface(WidgetTester tester) {
    tester.view.physicalSize = const Size(900, 2600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
  }

  Future<void> refresh(WidgetTester tester) =>
      tester.runAsync(() => controller.refresh());

  Future<void> dispose() async {
    controller.dispose();
    await repo.close();
  }
}

/// Pumps fixed frames without hanging on repeating animations.
Future<void> pumpLabFrames(
  WidgetTester tester, {
  int count = 6,
  int stepMs = 80,
}) async {
  for (var i = 0; i < count; i++) {
    await tester.pump(Duration(milliseconds: stepMs));
  }
}
