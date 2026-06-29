import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pubstore_flutter/core/error_handler.dart';

void main() {
  group('AppErrorHandler', () {
    late AppErrorHandler handler;

    setUp(() {
      handler = AppErrorHandler.instance;
    });

    test('is a singleton', () {
      expect(identical(AppErrorHandler.instance, AppErrorHandler.instance), true);
    });

    test('initialize sets FlutterError.onError', () {
      final originalHandler = FlutterError.onError;
      handler.initialize();
      expect(FlutterError.onError, isNot(equals(originalHandler)));
      FlutterError.onError = FlutterError.presentError;
    });

    test('handleUncaughtError logs error to errorLog', () {
      final initialCount = handler.errorLog.length;
      handler.handleUncaughtError(
        Exception('test async error'),
        StackTrace.current,
      );
      expect(handler.errorLog.length, equals(initialCount + 1));
      expect(
        handler.errorLog.last.exception.toString(),
        contains('test async error'),
      );
    });

    test('errorLog returns unmodifiable list', () {
      expect(
        () => handler.errorLog.add(
          FlutterErrorDetails(exception: Exception('hack')),
        ),
        throwsA(isA<UnsupportedError>()),
      );
    });
  });
}
