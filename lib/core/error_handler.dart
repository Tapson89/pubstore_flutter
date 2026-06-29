import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppErrorHandler {
  AppErrorHandler._();

  static final AppErrorHandler instance = AppErrorHandler._();

  final List<FlutterErrorDetails> _errorLog = [];

  List<FlutterErrorDetails> get errorLog => List.unmodifiable(_errorLog);

  void initialize() {
    FlutterError.onError = _handleFlutterError;
    ErrorWidget.builder = _buildErrorWidget;
  }

  void _handleFlutterError(FlutterErrorDetails details) {
    _errorLog.add(details);
    developer.log(
      'Flutter framework error',
      name: 'AppErrorHandler',
      error: details.exception,
      stackTrace: details.stack,
    );
    FlutterError.presentError(details);
  }

  void handleUncaughtError(Object error, StackTrace stack) {
    final details = FlutterErrorDetails(
      exception: error,
      stack: stack,
      library: 'application',
      context: ErrorDescription('in uncaught async error handler'),
    );
    _errorLog.add(details);
    developer.log(
      'Uncaught async error',
      name: 'AppErrorHandler',
      error: error,
      stackTrace: stack,
    );
    if (kDebugMode) {
      FlutterError.presentError(details);
    }
  }

  Widget _buildErrorWidget(FlutterErrorDetails details) {
    if (kDebugMode) {
      return ErrorWidget(details.exception);
    }
    return Material(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Text(
            'Something went wrong.\nPlease restart the app.',
            textAlign: TextAlign.center,
            textDirection: TextDirection.ltr,
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
