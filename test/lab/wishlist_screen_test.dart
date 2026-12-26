import 'package:material_ui/material_ui.dart';
import 'package:brewlog/screens/lab/lab_hub_screen.dart';
import 'package:brewlog/screens/lab/wishlist_screen.dart';
import 'package:flutter_test/flutter_test.dart';

import 'lab_harness.dart';

void main() {
  late LabHarness harness;
  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  testWidgets('wishlist empty states and adding wish + roaster', (
    tester,
  ) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const WishlistScreen()));
    await pumpLabFrames(tester);
    expect(find.text('Nothing wished for yet'), findsOneWidget);
    expect(find.text('No roasters yet'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextField, 'What do you want to try?'),
      'Ethiopia Guji',
    );
    await pumpLabFrames(tester);
    await tester.ensureVisible(find.text('Add to wishlist'));
    await tester.runAsync(() async {
      await tester.tap(find.text('Add to wishlist'));
      await Future<void>.delayed(const Duration(milliseconds: 80));
    });
    await pumpLabFrames(tester, count: 8);
    expect(harness.controller.wishlistItems, hasLength(1));
    expect(find.text('Ethiopia Guji'), findsWidgets);

    await tester.enterText(
      find.widgetWithText(TextField, 'Roaster name'),
      'Blue Tokai',
    );
    await tester.ensureVisible(find.text('Add roaster'));
    await tester.runAsync(() async {
      await tester.tap(find.text('Add roaster'));
      await Future<void>.delayed(const Duration(milliseconds: 80));
    });
    await pumpLabFrames(tester, count: 8);
    expect(harness.controller.roasterEntries, hasLength(1));
  });

  testWidgets('hub lists wishlist', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const LabHubScreen()));
    await pumpLabFrames(tester);
    expect(find.text('Wishlist & roasters'), findsOneWidget);
  });
}
