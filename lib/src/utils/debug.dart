import 'package:flutter/foundation.dart';

/// Debug utilities for swift_liquid
class SDebug {
  SDebug._();

  /// Whether debug mode is enabled
  static bool get isDebugMode => kDebugMode;

  /// Animation speed multiplier for testing (1.0 = normal speed)
  /// Set to higher values to speed up animations, lower to slow down
  static double animationSpeedMultiplier = 1.0;

  /// Log performance metrics
  static void logPerformance(String tag, Duration duration) {
    if (isDebugMode) {
      debugPrint('[$tag] Performance: ${duration.inMilliseconds}ms');
    }
  }

  /// Log with tag
  static void log(String tag, String message) {
    if (isDebugMode) {
      debugPrint('[$tag] $message');
    }
  }

  /// Log error
  static void logError(String tag, Object error, [StackTrace? stackTrace]) {
    if (isDebugMode) {
      debugPrint('[$tag] Error: $error');
      if (stackTrace != null) {
        debugPrint('[$tag] StackTrace: $stackTrace');
      }
    }
  }
}

