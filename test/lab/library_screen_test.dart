import 'package:brewlog/screens/lab/accessibility_screen.dart';
import 'package:brewlog/screens/lab/lab_hub_screen.dart';
import 'package:brewlog/screens/lab/library_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'lab_harness.dart';

void main() {
  late LabHarness harness;
  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  testWidgets('library empty states and saving a filter', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const LibraryScreen()));
    await pumpLabFrames(tester);
    expect(find.text('No saved filters'), findsOneWidget);
    expect(find.text('No photos yet'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextField, 'Filter name'),
      'Weekend favourites',
    );
    await pumpLabFrames(tester);
    await tester.ensureVisible(find.text('Save filter'));
    await tester.runAsync(() async {
      await tester.tap(find.text('Save filter'));
      await Future<void>.delayed(const Duration(milliseconds: 80));
    });
    await pumpLabFrames(tester, count: 8);
    expect(harness.controller.savedFilters, hasLength(1));
    expect(find.text('Weekend favourites'), findsWidgets);
  });

  testWidgets('accessibility screen shows contrast and scale', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const AccessibilityScreen()));
    await pumpLabFrames(tester);
    expect(find.text('Ink on Cream'), findsOneWidget);
    expect(find.text('13.65:1'), findsWidgets);
    expect(find.textContaining('System text scale'), findsOneWidget);
  });

  testWidgets('hub lists filters/photos and accessibility', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const LabHubScreen()));
    await pumpLabFrames(tester);
    expect(find.text('Filters & photos'), findsOneWidget);
    expect(find.text('Accessibility'), findsOneWidget);
  });
}
