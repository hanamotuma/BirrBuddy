import 'package:birrbuddy/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('BirrBuddy app builds', (WidgetTester tester) async {
    await tester.pumpWidget(const BirrBuddyApp());

    expect(find.byType(BirrBuddyApp), findsOneWidget);
  });
}
