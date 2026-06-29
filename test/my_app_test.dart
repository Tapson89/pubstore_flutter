import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pubstore_flutter/main.dart';

void main() {
  group('MyApp', () {
    testWidgets('renders a MaterialApp', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      expect(find.byType(MaterialApp), findsOneWidget);
    });

    testWidgets('has correct app title', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      final materialApp =
          tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.title, 'Flutter Demo');
    });

    testWidgets('uses deepPurple color scheme', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      final materialApp =
          tester.widget<MaterialApp>(find.byType(MaterialApp));
      final colorScheme = materialApp.theme!.colorScheme;
      expect(colorScheme, isNotNull);
      // Verify it's based on deepPurple seed
      expect(
        ColorScheme.fromSeed(seedColor: Colors.deepPurple).primary,
        equals(colorScheme.primary),
      );
    });

    testWidgets('home is MyHomePage with correct title',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      expect(find.byType(MyHomePage), findsOneWidget);
      expect(find.text('Flutter Demo Home Page'), findsOneWidget);
    });
  });
}
