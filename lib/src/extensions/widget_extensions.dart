import 'package:flutter/material.dart';
import 'package:swift_liquid/src/buttons/scale_tap.dart';

/// Extension to add liquid tap effects to any widget
/// 
/// Similar to wrapping with [SGestureDetector], but as an extension method.
/// 
/// Example:
/// ```dart
/// Container(
///   width: 100,
///   height: 100,
///   color: Colors.blue,
/// )
/// .sGestureDetector(
///   onPressed: () => print('Tapped'),
///   onLongPress: () => print('Long pressed'),
/// )
/// ```
extension WidgetLiquidExtensions on Widget {
  /// Add liquid tap effects to any widget
  /// 
  /// Wraps the widget with [SGestureDetector] to provide:
  /// - Scale animation on tap
  /// - Stretch effects during drag
  /// - Spring physics animations
  /// - Long press support
  /// 
  /// Parameters match [SGestureDetector] exactly.
  Widget sGestureDetector({
    VoidCallback? onPressed,
    VoidCallback? onLongPress,
    double scaleOnPress = 1.1,
    Duration longPressDuration = const Duration(milliseconds: 500),
    bool autoScaleBySize = true,
    double basePixelIncrease = 10.0,
    double stretchSpringDamping = 10.0,
    double stretchSensitivity = 1.0,
    double translateSensitivity = 1.0,
    bool enableBrightness = false,
  }) {
    return SGestureDetector(
      onPressed: onPressed,
      onLongPress: onLongPress,
      scaleOnPress: scaleOnPress,
      longPressDuration: longPressDuration,
      autoScaleBySize: autoScaleBySize,
      basePixelIncrease: basePixelIncrease,
      stretchSpringDamping: stretchSpringDamping,
      stretchSensitivity: stretchSensitivity,
      translateSensitivity: translateSensitivity,
      enableBrightness: enableBrightness,
      child: this,
    );
  }
}

