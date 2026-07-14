import 'package:flutter_test/flutter_test.dart';

import 'package:dms/main.dart';

void main() {
  testWidgets('DMS app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const DMSApp());
    await tester.pumpAndSettle();

    // Verify the splash/placeholder screen renders
    expect(find.text('Splash Screen'), findsOneWidget);
  });
}
