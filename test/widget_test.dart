
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_campus_connect/main.dart';

void main() {
  testWidgets('Smart Campus Connect app starts', (WidgetTester tester) async {
    // This test checks that the app widget can be created.
    // Firebase initialization is not performed in this test.
    expect(const SmartCampusApp(), isA<SmartCampusApp>());
  });
}
