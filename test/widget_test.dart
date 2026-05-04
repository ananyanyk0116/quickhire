import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quickhire/main.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());
    expect(find.text('QuickHire'), findsOneWidget);
  });
}