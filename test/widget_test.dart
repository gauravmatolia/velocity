import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:velocity/main.dart';

void main() {
  testWidgets('Velocity app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const VelocityApp());
    // Splash screen should be visible
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
