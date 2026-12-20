import 'package:flutter_test/flutter_test.dart';
import 'package:spedi/main.dart';

void main() {
  testWidgets('ShipControllerApp builds', (WidgetTester tester) async {
    await tester.pumpWidget(const ShipControllerApp());
    await tester.pump();
    expect(find.byType(ShipControllerApp), findsOneWidget);
  });
}