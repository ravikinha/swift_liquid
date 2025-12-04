import 'dart:ui';
import 'package:flutter/material.dart';

/// A glass-type container widget with built-in radius and backdrop blur effect.
///
/// Similar to Flutter's `Container` but with iOS-style glass morphism effect.
/// Automatically applies semi-transparent background and backdrop blur.
///
/// **Key Features:**
/// - Automatic intrinsic sizing (sizes to content when width/height are null)
/// - Glass morphism effect with backdrop blur
/// - Smart decoration merging (preserves custom decoration properties)
/// - Performance optimized (blur only when needed)
///
/// Example:
/// ```dart
/// // Auto-sized based on content
/// SContainer(
///   padding: EdgeInsets.all(16),
///   child: Text('Glass Container'),
/// )
///
/// // Fixed size
/// SContainer(
///   width: 200,
///   height: 200,
///   padding: EdgeInsets.all(16),
///   child: Text('Glass Container'),
/// )
/// ```
class SContainer extends StatelessWidget {
  /// The child widget contained by this container.
  final Widget? child;

  /// How to align the child within the container.
  final AlignmentGeometry? alignment;

  /// Empty space to inscribe inside the container.
  final EdgeInsetsGeometry? padding;

  /// Empty space to surround the child and margin.
  final EdgeInsetsGeometry? margin;

  /// The decoration to paint behind the child.
  /// 
  /// **Note:** If provided, glass effect properties (color, borderRadius, border, boxShadow)
  /// will be merged with your decoration. To fully override, set [enableGlassEffect] to false.
  final Decoration? decoration;

  /// The decoration to paint in front of the child.
  final Decoration? foregroundDecoration;

  /// The width of the container.
  /// 
  /// If null, container sizes to fit its content (intrinsic width).
  final double? width;

  /// The height of the container.
  /// 
  /// If null, container sizes to fit its content (intrinsic height).
  final double? height;

  /// Constraints to apply to the child.
  final BoxConstraints? constraints;

  /// The alignment of the origin, relative to the size of the container.
  final AlignmentGeometry? transformAlignment;

  /// The transformation matrix to apply before painting the container.
  final Matrix4? transform;

  /// The clip behavior for the container.
  final Clip clipBehavior;

  /// Border radius for the container (default: 20.0)
  /// 
  /// Only used if [decoration] is null or doesn't specify borderRadius.
  final double? borderRadius;

  /// Background color (default: semi-transparent white for glass effect)
  /// 
  /// Only used if [decoration] is null or doesn't specify color.
  final Color? color;

  /// Border for the container
  /// 
  /// Only used if [decoration] is null or doesn't specify border.
  final BoxBorder? border;

  /// Box shadow for the container
  /// 
  /// Only used if [decoration] is null or doesn't specify boxShadow.
  final List<BoxShadow>? boxShadow;

  /// Whether to apply glass effect (default: true)
  /// 
  /// When false, behaves like a regular Container with the specified properties.
  final bool enableGlassEffect;

  /// Whether to apply backdrop blur (default: true)
  /// 
  /// Only effective when [enableGlassEffect] is true and color is semi-transparent.
  final bool enableBlur;

  /// Blur sigma value (default: 5.0)
  /// 
  /// Higher values = more blur. Only used when [enableBlur] is true.
  final double blurSigma;

  const SContainer({
    super.key,
    this.child,
    this.alignment,
    this.padding,
    this.margin,
    this.decoration,
    this.foregroundDecoration,
    this.width,
    this.height,
    this.constraints,
    this.transformAlignment,
    this.transform,
    this.clipBehavior = Clip.none,
    this.borderRadius,
    this.color,
    this.border,
    this.boxShadow,
    this.enableGlassEffect = true,
    this.enableBlur = true,
    this.blurSigma = 5.0,
  });

  @override
  Widget build(BuildContext context) {
    // Default glass effect color
    final glassColor = color ?? Colors.white.withAlpha(200);
    final radius = borderRadius ?? 20.0;

    // Build decoration - merge with custom decoration if provided
    final BoxDecoration finalDecoration;
    if (decoration != null) {
      // If custom decoration is provided, merge glass effect properties
      if (decoration is BoxDecoration) {
        final customDec = decoration as BoxDecoration;
        finalDecoration = customDec.copyWith(
          // Merge color if not specified in custom decoration
          color: customDec.color ?? (enableGlassEffect ? glassColor : null),
          // Merge borderRadius if not specified
          borderRadius: customDec.borderRadius ??
              (enableGlassEffect ? BorderRadius.circular(radius) : null),
          // Merge border if not specified
          border: customDec.border ?? (enableGlassEffect ? border : null),
          // Merge boxShadow if not specified
          boxShadow: customDec.boxShadow ??
              (enableGlassEffect
                  ? (boxShadow ??
                      [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ])
                  : null),
        );
      } else {
        // Non-BoxDecoration: use as-is, but this is rare
        finalDecoration = decoration as BoxDecoration;
      }
    } else {
      // No custom decoration: use glass effect defaults
      finalDecoration = enableGlassEffect
          ? BoxDecoration(
              color: glassColor,
              borderRadius: BorderRadius.circular(radius),
              border: border,
              boxShadow: boxShadow ??
                  [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
            )
          : const BoxDecoration();
    }

    // Extract borderRadius for clipping (needed for blur)
    final clipRadius = finalDecoration.borderRadius as BorderRadius? ??
        (enableGlassEffect ? BorderRadius.circular(radius) : BorderRadius.zero);

    // Build the container
    // Container already sizes to content when width/height are null
    // No need for IntrinsicWidth/IntrinsicHeight which can cause performance issues
    Widget container = Container(
      key: key,
      alignment: alignment,
      padding: padding,
      margin: margin,
      decoration: finalDecoration,
      foregroundDecoration: foregroundDecoration,
      width: width, // If null, Container sizes to content automatically
      height: height, // If null, Container sizes to content automatically
      constraints: constraints,
      transformAlignment: transformAlignment,
      transform: transform,
      clipBehavior: clipBehavior,
      child: child,
    );

    // Apply backdrop blur if enabled and conditions are met
    final shouldApplyBlur = enableGlassEffect &&
        enableBlur &&
        finalDecoration.color != null &&
        (finalDecoration.color!.a * 255.0).round().clamp(0, 255) < 255;

    if (shouldApplyBlur) {
      // Clip to match border radius before applying blur
      container = ClipRRect(
        borderRadius: clipRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: container,
        ),
      );
    } else if (enableGlassEffect && finalDecoration.borderRadius != null) {
      // Even without blur, clip to border radius if specified
      container = ClipRRect(
        borderRadius: clipRadius,
        child: container,
      );
    }

    return container;
  }
}
