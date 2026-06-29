import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pubstore_flutter/main.dart';

void main() {
  group('Counter functionality', () {
    testWidgets('counter starts at 0', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      expect(find.text('0'), findsOneWidget);
    });

    testWidgets('counter increments by 1 on single tap',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();

      expect(find.text('1'), findsOneWidget);
      expect(find.text('0'), findsNothing);
    });

    testWidgets('counter increments correctly on multiple taps',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      // Tap 5 times
      for (int i = 0; i < 5; i++) {
        await tester.tap(find.byIcon(Icons.add));
        await tester.pump();
      }

      expect(find.text('5'), findsOneWidget);
      expect(find.text('0'), findsNothing);
    });

    testWidgets('counter increments sequentially',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      // Verify each step
      expect(find.text('0'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
      expect(find.text('1'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
      expect(find.text('2'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
      expect(find.text('3'), findsOneWidget);
    });

    testWidgets('counter handles many increments',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      for (int i = 0; i < 100; i++) {
        await tester.tap(find.byIcon(Icons.add));
        await tester.pump();
      }

      expect(find.text('100'), findsOneWidget);
    });

    testWidgets('tapping FAB triggers setState and updates UI',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      // Before tap
      expect(find.text('0'), findsOneWidget);

      // Tap the FAB
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pump();

      // After tap - verify UI updates
      expect(find.text('1'), findsOneWidget);
    });

    testWidgets('counter state persists across rebuilds within same widget tree',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      // Increment counter
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
      expect(find.text('1'), findsOneWidget);

      // Pump widget again (triggers rebuild)
      await tester.pump();
      expect(find.text('1'), findsOneWidget);
    });

    testWidgets('counter resets when widget is recreated',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      // Increment
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
      expect(find.text('1'), findsOneWidget);

      // Recreate the widget tree (new key forces new state)
      await tester.pumpWidget(const MyApp(key: ValueKey('new')));
      expect(find.text('0'), findsOneWidget);
    });
  });
}
