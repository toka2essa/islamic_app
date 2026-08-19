import 'package:flutter_test/flutter_test.dart';
import 'package:islamic_app/main.dart';

void main() {
  testWidgets('Islamic App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 3));
    expect(find.byType(MyApp), findsOneWidget);
  });
}
