import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pubstore_flutter/main.dart';

void main() {
  group('MyHomePage', () {
    Widget createTestWidget({String title = 'Test Title'}) {
      return MaterialApp(
        home: MyHomePage(title: title),
      );
    }

    group('AppBar', () {
      testWidgets('renders an AppBar', (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget());
        expect(find.byType(AppBar), findsOneWidget);
      });

      testWidgets('displays the provided title', (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget(title: 'Custom Title'));
        expect(find.text('Custom Title'), findsOneWidget);
      });

      testWidgets('has inversePrimary background color',
          (WidgetTester tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            ),
            home: const MyHomePage(title: 'Test'),
          ),
        );
        final appBar = tester.widget<AppBar>(find.byType(AppBar));
        final context = tester.element(find.byType(AppBar));
        final expectedColor =
            Theme.of(context).colorScheme.inversePrimary;
        expect(appBar.backgroundColor, equals(expectedColor));
      });
    });

    group('Body', () {
      testWidgets('displays instruction text', (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget());
        expect(
          find.text('You have pushed the button this many times:'),
          findsOneWidget,
        );
      });

      testWidgets('displays counter value as 0 initially',
          (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget());
        expect(find.text('0'), findsOneWidget);
      });

      testWidgets('counter text uses headlineMedium style',
          (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget());
        final counterText = tester.widget<Text>(find.text('0'));
        final context = tester.element(find.text('0'));
        final expectedStyle = Theme.of(context).textTheme.headlineMedium;
        expect(counterText.style, equals(expectedStyle));
      });

      testWidgets('body is centered', (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget());
        // The Scaffold body contains a Center widget
        final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
        expect(scaffold.body, isA<Center>());
      });

      testWidgets('uses a Column with center alignment',
          (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget());
        final column = tester.widget<Column>(find.byType(Column));
        expect(column.mainAxisAlignment, MainAxisAlignment.center);
      });
    });

    group('FloatingActionButton', () {
      testWidgets('renders a FAB', (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget());
        expect(find.byType(FloatingActionButton), findsOneWidget);
      });

      testWidgets('FAB has add icon', (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget());
        expect(find.byIcon(Icons.add), findsOneWidget);
      });

      testWidgets('FAB has Increment tooltip', (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget());
        final fab = tester.widget<FloatingActionButton>(
            find.byType(FloatingActionButton));
        expect(fab.tooltip, 'Increment');
      });
    });

    group('Scaffold', () {
      testWidgets('renders a Scaffold', (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget());
        expect(find.byType(Scaffold), findsOneWidget);
      });
    });
  });
}
