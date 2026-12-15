import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:dart_app/main.dart';

void main() {
  testWidgets('opens chat and sends a message', (WidgetTester tester) async {
    await tester.pumpWidget(const AmcDemoApp());

    expect(find.text('Welcome to Chat'), findsOneWidget);
    expect(find.text('Chat'), findsNothing);

    await tester.tap(find.byTooltip('Toggle Chat'));
    await tester.pump();

    expect(find.text('Chat'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Test message');
    await tester.tap(find.byIcon(Icons.send));
    await tester.pump();

    expect(find.text('Test message'), findsOneWidget);
  });

  testWidgets('drawer opens Settings section', (WidgetTester tester) async {
    await tester.pumpWidget(const AmcDemoApp());

    final scaffold = tester.state<ScaffoldState>(find.byType(Scaffold));
    scaffold.openDrawer();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Settings Area'), findsOneWidget);
  });
}
