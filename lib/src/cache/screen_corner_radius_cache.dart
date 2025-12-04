import 'dart:ui' show Radius;
import 'package:screen_corner_radius/screen_corner_radius.dart';

// ignore: avoid_classes_with_only_static_members
class ScreenCornerRadiusCache {
  static double? _value;

  static Future<double?> get() async {
    if (_value != null) {
      return _value;
    }
    try {
      final result = await ScreenCornerRadius.get();
      // ScreenCornerRadius.get() returns a Radius object or null
      final radius = result as Radius?;
      if (radius != null) {
        // Use x property (or y, they should be the same for circular radius)
        _value = radius.x; // or radius.y, both should be the same for circular
      } else {
        _value = 0.0;
      }
    } catch (err) {
      _value = 0.0;
    }
    return _value;
  }

  static void clear() {
    _value = null;
  }
}
