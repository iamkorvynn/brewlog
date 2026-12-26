import 'package:brewlog/screens/lab/lab_hub_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'lab_harness.dart';

void main() {
  late LabHarness harness;
  setUp(() => harness = LabHarness());
  tearDown(() => harness.dispose());

  testWidgets('hub search filters modules', (tester) async {
    harness.setTallSurface(tester);
    await harness.refresh(tester);
    await tester.pumpWidget(harness.wrap(const LabHubScreen()));
    await pumpLabFrames(tester);
    expect(find.text('Extraction & yield'), findsOneWidget);
    expect(find.text('Cost per cup'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'timer');
    await pumpLabFrames(tester);
    expect(find.text('Guided brew timer'), findsOneWidget);
    expect(find.text('Cost per cup'), findsNothing);

    await tester.enterText(find.byType(TextField).first, 'zzzz');
    await pumpLabFrames(tester);
    expect(find.text('No modules match'), findsOneWidget);
  });
}
