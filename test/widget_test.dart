// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:call_api/main.dart';
import 'package:call_api/screens/home_screen.dart';

void main() {
  testWidgets('HomeScreen tabs are present', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    // four category tabs should exist
    expect(find.text('laptops'), findsOneWidget);
    expect(find.text('mobile accessories'), findsOneWidget);
    expect(find.text('smartphones'), findsOneWidget);
    expect(find.text('tablets'), findsOneWidget);
  });

  testWidgets('ProductDetailScreen displays data', (WidgetTester tester) async {
    // create a dummy product
    final product = Product(
      id: 42,
      title: 'Test Product',
      description: 'A product for testing',
      price: 123.45,
      thumbnail: '',
    );

    await tester.pumpWidget(
      MaterialApp(home: ProductDetailScreen(product: product)),
    );

    // verify that details are shown
    expect(find.text('Test Product'), findsOneWidget);
    expect(find.text('A product for testing'), findsOneWidget);
    expect(find.text('Price: \$123.45'), findsOneWidget);
    expect(find.text('ID: 42'), findsOneWidget);
  });
}
