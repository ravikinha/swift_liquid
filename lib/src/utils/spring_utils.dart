import 'package:flutter/physics.dart';

/// Utility class for common spring configurations used in swift_liquid
/// 
/// These spring configurations are optimized for iOS-style liquid interactions.
/// For declarative animations, consider using swift_animations package instead.
class SSpringConfigs {
  SSpringConfigs._();

  /// Fast and elastic spring for tap down - high stiffness, low damping
  /// Used for: Scale tap press animations
  static const SpringDescription tapDown = SpringDescription(
    mass: 1.2,
    stiffness: 500.0,
    damping: 15.0,
  );

  /// Slower, smoother spring for release - lower stiffness, higher damping
  /// Used for: Scale tap release animations
  static const SpringDescription tapRelease = SpringDescription(
    mass: 1.0,
    stiffness: 180.0,
    damping: 24.0,
  );

  /// Elastic spring for stretch reset - bouncy
  /// Used for: Stretch animation reset in scale tap
  static SpringDescription stretchReset(double damping) {
    return SpringDescription(
      mass: 1.0,
      stiffness: 250.0,
      damping: damping,
    );
  }

  /// iOS-style spring for bottom sheet entry - snappier with less bounce
  /// Used for: Bottom sheet entry animations
  static const SpringDescription bottomSheetEntry = SpringDescription(
    mass: 1.0,
    stiffness: 380.0,
    damping: 32.0,
  );

  /// Fast spring for bottom sheet dismiss
  /// Used for: Bottom sheet drag-to-dismiss animations
  static const SpringDescription bottomSheetDismiss = SpringDescription(
    mass: 1.0,
    stiffness: 300.0,
    damping: 25.0,
  );

  /// Smooth spring for bottom sheet reset
  /// Used for: Bottom sheet drag reset animations
  static const SpringDescription bottomSheetReset = SpringDescription(
    mass: 1.0,
    stiffness: 380.0,
    damping: 32.0,
  );
}

