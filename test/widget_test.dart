import 'package:flutter_test/flutter_test.dart';
import 'package:jobfolio/app/app.dart';

void main() {
  testWidgets('App renders without crashing', (WidgetTester tester) async {
    // Smoke test — just verify the app widget builds.
    // Supabase is not initialized in tests, so the router redirect
    // will fail. This test will be expanded once we set up test mocks.
    // For now, we just verify the widget tree can be constructed.
    await tester.pumpWidget(const JobfolioApp());
  });
}
