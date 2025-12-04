import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:swift_liquid/src/cache/screen_corner_radius_cache.dart';
import 'package:swift_liquid/src/modals/custom_bottom_sheet_wrapper.dart';
import 'package:swift_liquid/src/modals/menu_option.dart';

/// Configuration constants for the custom bottom sheet
class BottomSheetConfig {
  BottomSheetConfig._(); // Private constructor to prevent instantiation

  // Animation Durations
  /// Duration for the entry animation (spring animation)
  static const Duration entryDuration = Duration(milliseconds: 500);

  /// Duration for the exit animation when in popover mode
  static const Duration exitDurationPopover = Duration(milliseconds: 250);

  /// Duration for the exit animation in normal mode
  static const Duration exitDurationNormal = Duration(milliseconds: 400);

  /// Duration for the animated alignment transition
  static const Duration alignmentDuration = Duration(milliseconds: 750);

  /// Delay before the barrier becomes clickable to prevent accidental dismissals
  static const Duration barrierClickableDelay = Duration(milliseconds: 500);

  // Dimensions
  /// Maximum width for the bottom sheet on larger screens
  static const double maxWidth = 450.0;

  /// Minimum screen width to be considered a tablet for layout purposes
  static const double tabletWidthThreshold = 450.0;

  /// Minimum shortest side to be considered a tablet (for keyboard handling)
  static const double tabletShortestSideThreshold = 600.0;

  /// Default padding around popovers
  static const double popoverPadding = 16.0;

  /// Edge padding for the bottom sheet container
  static const double edgePadding = 8.0;

  // Spring Physics
  /// Mass parameter for the spring animation (affects inertia)
  static const double springMass = 1.0;

  /// Stiffness parameter for the spring animation (affects speed)
  static const double springStiffness = 380.0;

  /// Damping parameter for the spring animation (affects bounce)
  static const double springDamping = 32.0;

  /// Initial velocity for the spring animation (affects entry feel)
  static const double springInitialVelocity = 2.5;

  // Visual Effects
  /// Default alpha value for the barrier overlay
  static const double barrierAlpha = 0.32;

  /// Center point for blur calculation in popover animations
  static const double blurCenterPoint = 0.5;

  /// Multiplier for blur intensity calculation
  static const double blurMultiplier = 10.0;

  // Mathematical Constants
  /// Alignment range minimum (-1.0 represents left/top alignment)
  static const double alignmentMin = -1.0;

  /// Alignment range maximum (1.0 represents right/bottom alignment)
  static const double alignmentMax = 1.0;

  /// Anchor to alignment conversion factor
  static const double anchorToAlignmentFactor = 2.0;

  /// Progress clamp minimum value
  static const double progressMin = 0.0;

  /// Progress clamp maximum value
  static const double progressMax = 1.0;
}

/// Data class representing the calculated position of a popover
class PopoverPosition {
  final double? top;
  final double? bottom;
  final double left;
  final Alignment alignment;
  final double maxHeight;

  const PopoverPosition({this.top, this.bottom, required this.left, required this.alignment, required this.maxHeight});
}

/// Calculator for popover positioning logic
class PopoverPositionCalculator {
  final Offset sourcePosition;
  final Size sourceSize;
  final double screenWidth;
  final double screenHeight;
  final double popoverWidth;
  final double padding;

  PopoverPositionCalculator({
    required this.sourcePosition,
    required this.sourceSize,
    required this.screenWidth,
    required this.screenHeight,
    required this.popoverWidth,
    this.padding = BottomSheetConfig.popoverPadding,
  });

  /// Calculate the optimal position for the popover
  PopoverPosition calculate() {
    final sourceCenterX = sourcePosition.dx + sourceSize.width / 2;
    final availableTop = (sourcePosition.dy - padding).clamp(0.0, double.infinity);
    final availableBottom = (screenHeight - (sourcePosition.dy + sourceSize.height) - padding).clamp(0.0, double.infinity);

    final showBelow = availableBottom >= availableTop;

    final double? top = showBelow ? sourcePosition.dy + sourceSize.height : null;
    final double? bottom = !showBelow ? screenHeight - sourcePosition.dy : null;
    final double left = _calculateLeft(sourceCenterX);
    final Alignment alignment = _calculateAlignment(sourceCenterX, left, top);

    return PopoverPosition(
      top: top,
      bottom: bottom,
      left: left,
      alignment: alignment,
      maxHeight: (showBelow ? availableBottom : availableTop).clamp(0.0, double.infinity),
    );
  }

  double _calculateLeft(double sourceCenterX) {
    final idealLeft = sourceCenterX - (popoverWidth / 2);
    if (idealLeft < padding) return padding;
    if (idealLeft + popoverWidth > screenWidth - padding) {
      return screenWidth - popoverWidth - padding;
    }
    return idealLeft;
  }

  Alignment _calculateAlignment(double sourceCenterX, double left, double? top) {
    final anchor = (sourceCenterX - left) / popoverWidth;
    final alignX = (anchor * BottomSheetConfig.anchorToAlignmentFactor - BottomSheetConfig.alignmentMax).clamp(
      BottomSheetConfig.alignmentMin,
      BottomSheetConfig.alignmentMax,
    );
    final alignY = top != null ? BottomSheetConfig.alignmentMin : BottomSheetConfig.alignmentMax;
    return Alignment(alignX, alignY);
  }
}

/// Controller to programmatically control the custom bottom sheet
class SBottomSheetController {
  final List<VoidCallback> _whenCompleteCallbacks = [];
  final List<VoidCallback> _onVisibleCallbacks = [];
  final List<VoidCallback> _onHiddenCallbacks = [];
  bool _isDisposed = false;
  bool _isOpen = false;
  bool _isVisible = false;

  /// Whether the bottom sheet is currently open
  bool get isOpen => _isOpen && !_isDisposed;

  /// Whether the bottom sheet is currently visible (animation completed)
  bool get isVisible => _isVisible && !_isDisposed;

  /// Register a callback to be called when the sheet is dismissed
  void whenComplete(VoidCallback callback) {
    if (_isDisposed) return;
    _whenCompleteCallbacks.add(callback);
  }

  /// Register a callback to be called when the sheet becomes visible
  void onVisible(VoidCallback callback) {
    if (_isDisposed) return;
    _onVisibleCallbacks.add(callback);
  }

  /// Register a callback to be called when the sheet is hidden
  void onHidden(VoidCallback callback) {
    if (_isDisposed) return;
    _onHiddenCallbacks.add(callback);
  }

  void _markAsOpen() {
    _isOpen = true;
  }

  void _markAsVisible() {
    _isVisible = true;
    if (_isDisposed) return;
    for (final callback in _onVisibleCallbacks) {
      try {
        callback();
      } catch (e) {
        debugPrint('Error in onVisible callback: $e');
      }
    }
  }

  void _markAsHidden() {
    _isVisible = false;
    if (_isDisposed) return;
    for (final callback in _onHiddenCallbacks) {
      try {
        callback();
      } catch (e) {
        debugPrint('Error in onHidden callback: $e');
      }
    }
  }

  void _executeWhenComplete() {
    if (_isDisposed) return;
    _markAsHidden();
    _isOpen = false;
    for (final callback in _whenCompleteCallbacks) {
      try {
        callback();
      } catch (e) {
        // Log error instead of crashing
        debugPrint('Error in whenComplete callback: $e');
      }
    }
    _whenCompleteCallbacks.clear();
    _onVisibleCallbacks.clear();
    _onHiddenCallbacks.clear();
    _isDisposed = true;
  }

  /// Dispose the controller and clear all callbacks
  void dispose() {
    _whenCompleteCallbacks.clear();
    _onVisibleCallbacks.clear();
    _onHiddenCallbacks.clear();
    _isDisposed = true;
    _isOpen = false;
    _isVisible = false;
  }
}

/// Custom ModalRoute for the bottom sheet with full control
class SBottomSheetRoute<T> extends ModalRoute<T> {
  final WidgetBuilder builder;
  final Color backgroundColor;
  final Color barrierColorValue;
  final bool enableDrag;
  final double screenCornerRadius;
  final SBottomSheetController sheetController;
  final bool enablePopoverEffect;
  final BuildContext sourceContext;
  final double? width;
  final Offset? popoverPosition;

  SBottomSheetRoute({
    required this.builder,
    required this.backgroundColor,
    required this.barrierColorValue,
    required this.enableDrag,
    required this.screenCornerRadius,
    required this.sheetController,
    this.popoverPosition,
    this.enablePopoverEffect = false,
    required this.sourceContext,
    this.width,
  });

  @override
  Duration get transitionDuration => BottomSheetConfig.entryDuration;

  @override
  Duration get reverseTransitionDuration =>
      enablePopoverEffect ? BottomSheetConfig.exitDurationPopover : BottomSheetConfig.exitDurationNormal;

  @override
  bool get opaque => false;

  @override
  bool get maintainState => true;

  @override
  bool get barrierDismissible => true;

  @override
  Color? get barrierColor => null; // We handle it manually in buildTransitions

  @override
  String? get barrierLabel => 'Dismiss';

  late AnimationController _animationController;
  bool _barrierClickable = false;
  bool _barrierClicked = false;
  Timer? _barrierTimer;
  Offset? _sourcePosition;
  Size? _sourceSize;
  double? _width;
  Alignment _alignment = Alignment.center;
  Size? _lastScreenSize;

  @override
  AnimationController createAnimationController() {
    // Keep the controller unbounded for the spring entry; reverse reads will be
    // clamped via _resolvedProgress to avoid non-finite values.
    return _animationController = AnimationController(
      vsync: navigator!,
      duration: transitionDuration,
      reverseDuration: reverseTransitionDuration,
      upperBound: double.infinity, // ← Questo simula "unbounded" solo sopra
    );
  }

  @override
  bool didPop(T? result) {
    _barrierClicked = true;
    return super.didPop(result);
  }

  void _calculateSourcePosition() {
    if (enablePopoverEffect) {
      if (popoverPosition != null) {
        // Prioritize popoverPosition parameter for the popover position
        // When position is provided, treat it as top-left corner with a small size
        // so the popover can calculate proper positioning
        _sourcePosition = popoverPosition;
        _sourceSize = const Size(1, 1); // Small size to allow proper center calculation
      } else if (sourceContext.mounted) {
        // Capture source position once if popover effect is enabled
        final RenderBox? renderBox = sourceContext.findRenderObject() as RenderBox?;
        if (renderBox != null) {
          _sourcePosition = renderBox.localToGlobal(Offset.zero);
          _sourceSize = renderBox.size;
        }
      }
    }
  }

  @override
  TickerFuture didPush() {
    super.didPush(); // ✅ DEVI chiamarlo - notifica solo il framework, non avvia animazioni

    // Mark controller as open
    sheetController._markAsOpen();

    _calculateSourcePosition();

    _width = width;

    // Enable barrier click after delay to prevent accidental dismissals
    _barrierTimer = Timer(BottomSheetConfig.barrierClickableDelay, () {
      _barrierClickable = true;
    });

    // iOS-style spring animation: snappier with less bounce
    // Note: Using direct SpringSimulation for precise control over route animation
    // This is optimal for ModalRoute animations where we need exact timing control
    const spring = SpringDescription(
      mass: BottomSheetConfig.springMass,
      stiffness: BottomSheetConfig.springStiffness,
      damping: BottomSheetConfig.springDamping,
    );
    // Add initial velocity for more natural entry
    final simulation = SpringSimulation(
      spring,
      BottomSheetConfig.progressMin,
      BottomSheetConfig.progressMax,
      BottomSheetConfig.springInitialVelocity,
    );
    
    // Mark as visible when animation completes
    final future = _animationController.animateWith(simulation);
    future.then((_) {
      sheetController._markAsVisible();
    });
    
    return future;
  }

  @override
  void dispose() {
    _barrierTimer?.cancel();
    sheetController._executeWhenComplete();
    super.dispose();
  }

  double _resolvedProgress() {
    final value = _animationController.value;
    // myPrint('Value: $value, Status: ${_animationController.status}');
    if (!value.isFinite) {
      return BottomSheetConfig.progressMin;
    }

    final status = _animationController.status;
    if (status == AnimationStatus.reverse || status == AnimationStatus.dismissed) {
      final clamped = value.clamp(BottomSheetConfig.progressMin, BottomSheetConfig.progressMax);
      return Curves.easeOut.transform(clamped);
    }

    return value;
  }

  PopoverPosition? _popoverPosition;

  void _calculatePopoverPosition(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    _calculateSourcePosition();

    // Use cached source position and size
    if (_sourcePosition == null || _sourceSize == null) return;

    _width = min(screenSize.width, width ?? BottomSheetConfig.maxWidth);
    final popoverWidth = _width ?? BottomSheetConfig.maxWidth;

    // Calculate popover position using the dedicated calculator
    final calculator = PopoverPositionCalculator(
      sourcePosition: _sourcePosition!,
      sourceSize: _sourceSize!,
      screenWidth: screenSize.width,
      screenHeight: screenSize.height,
      popoverWidth: popoverWidth,
    );

    _popoverPosition = calculator.calculate();
    _alignment = _popoverPosition!.alignment;
  }

  @override
  Widget buildPage(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) {
    final screenWidth = MediaQuery.of(context).size.width;

    if (enablePopoverEffect && _sourcePosition != null && _sourceSize != null) {
      // For popover: calculate position and alignment from source button
      _calculatePopoverPosition(context);
    } else {
      // For normal bottom sheet: use tablet/mobile logic
      final isTablet = screenWidth > BottomSheetConfig.tabletWidthThreshold;
      _alignment = isTablet ? Alignment.center : Alignment.bottomCenter;
      if (!isTablet) _width = screenWidth;
    }

    final content = MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: Padding(
        padding: EdgeInsets.only(
          left: BottomSheetConfig.edgePadding,
          right: BottomSheetConfig.edgePadding,
          bottom: screenCornerRadius > BottomSheetConfig.edgePadding || enablePopoverEffect
              ? BottomSheetConfig.edgePadding
              : 0,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: _width ?? BottomSheetConfig.maxWidth),
          child: AnimatedBuilder(
            animation: animation,
            builder: (context, child) {
              final value = animation.value;
              final status = animation.status;

              // Applica easeOut solo in reverse
              final progress = (status == AnimationStatus.reverse || status == AnimationStatus.dismissed)
                  ? Curves.fastOutSlowIn.transform(
                      value.clamp(BottomSheetConfig.progressMin, BottomSheetConfig.progressMax),
                    )
                  : value; // Forward: valore grezzo (può essere > 1.0)

              // Popover effect: scale ancorato in alto a destra
              if (enablePopoverEffect && _sourcePosition != null && _sourceSize != null) {
                return Transform.scale(scale: progress, alignment: _alignment, child: child);
              }

              // Default bottom sheet animation - translate to bottom of screen
              final screenHeight = MediaQuery.of(context).size.height;
              final translateY = (BottomSheetConfig.progressMax - progress) * screenHeight;

              return Transform.translate(
                offset: Offset(0, translateY),
                child: RepaintBoundary(child: child),
              );
            },
            child: Builder(
              builder: (context) {
                final mediaQuery = MediaQuery.of(context);
                final viewInsets = mediaQuery.viewInsets;
                final viewPadding = mediaQuery.viewPadding;

                // Su tablet/iPad il contenuto è centrato, quindi non serve
                // aggiungere padding per la tastiera
                final isTablet = mediaQuery.size.shortestSide >= BottomSheetConfig.tabletShortestSideThreshold;

                final bottomPadding = !enablePopoverEffect
                    ? (isTablet
                          ? viewPadding.bottom
                          : (viewInsets.bottom > 0 ? max(viewPadding.bottom, viewInsets.bottom) : viewPadding.bottom))
                    : 0;
                return SBottomSheetWrapper(
                  enableDrag: enableDrag,
                  enablePopoverEffect: enablePopoverEffect,
                  screenCornerRadius: screenCornerRadius,
                  backgroundColor: backgroundColor,
                  routeAnimation: animation,
                  onDismiss: () {
                    if (Navigator.of(context).canPop()) {
                      Navigator.of(context).pop();
                    }
                  },
                  child: Material(
                    color: backgroundColor,
                    child: Padding(
                      padding: EdgeInsets.only(bottom: bottomPadding.toDouble()),
                      child: RepaintBoundary(child: builder(context)),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );

    // If popover, don't use AnimatedAlign (Positioned will be used in buildTransitions)
    if (enablePopoverEffect && _popoverPosition != null) {
      return content;
    }

    // Default: use AnimatedAlign with smooth transition
    // Note: Using standard AnimatedAlign for alignment transitions
    // Spring physics are handled separately in didPush() for entry animation
    return AnimatedAlign(
      alignment: _alignment,
      duration: BottomSheetConfig.alignmentDuration,
      curve: Curves.easeInOut,
      child: content,
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    // Recalculate popover position if screen size changes
    if (enablePopoverEffect && _sourcePosition != null && _sourceSize != null) {
      final currentScreenSize = MediaQuery.of(context).size;

      // Recalculate only if screen size changed
      if (_lastScreenSize == null || _lastScreenSize != currentScreenSize) {
        _lastScreenSize = currentScreenSize;
        _calculatePopoverPosition(context);
      }
    }

    // Wrap child with Positioned if popover effect is enabled (using calculated values)
    Widget content = child;
    if (enablePopoverEffect && _popoverPosition != null) {
      // Ensure maxHeight is valid (positive and reasonable)
      final maxHeight = _popoverPosition!.maxHeight.clamp(0.0, double.infinity);
      content = Positioned(
        top: _popoverPosition!.top,
        left: _popoverPosition!.left,
        bottom: _popoverPosition!.bottom,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: maxHeight > 0 ? maxHeight : double.infinity,
          ),
          child: RepaintBoundary(child: child),
        ),
      );
    }

    // Barrier fade: use animation controller value (0.0 -> 1.0)
    return Stack(
      fit: StackFit.expand,
      children: [
        // Barrier with tap to dismiss (disabled during initial delay and after first click)
        AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            final progress = _resolvedProgress().clamp(BottomSheetConfig.progressMin, BottomSheetConfig.progressMax);
            return GestureDetector(
              onTap: (barrierDismissible && _barrierClickable && !_barrierClicked)
                  ? () {
                      _barrierClicked = true;
                      Navigator.of(context).maybePop();
                    }
                  : null,
              child: ColoredBox(color: barrierColorValue.withValues(alpha: barrierColorValue.a * progress)),
            );
          },
        ),
        content,
      ],
    );
  }
}

/// Internal base function for showing modals
/// Use [showSModalBottomSheet] or [showSMenu] for public APIs
SBottomSheetController _showSModalBottomSheetInternal({
  required BuildContext context,
  required Widget child,
  Color? backgroundColor,
  Color? barrierColor,
  bool enableDrag = true,
  bool useRootNavigator = false,
  bool enablePopoverEffect = false,
  double? width,
  double? borderRadius,
  Offset? popoverPosition,
}) {
  final controller = SBottomSheetController();

  // Get screen corner radius asynchronously
  ScreenCornerRadiusCache.get().then((corner) {
    if (!context.mounted) return;

    final route = SBottomSheetRoute(
      builder: (context) => child,
      backgroundColor: backgroundColor ?? Colors.white,
      barrierColorValue: barrierColor ?? Colors.black.withValues(alpha: BottomSheetConfig.barrierAlpha),
      enableDrag: enableDrag,
      screenCornerRadius:
          borderRadius ??
          (corner != null ? max(0, corner - BottomSheetConfig.edgePadding) : BottomSheetConfig.progressMin),
      sheetController: controller,
      enablePopoverEffect: enablePopoverEffect,
      sourceContext: context,
      popoverPosition: popoverPosition,
      width: width,
    );

    Navigator.of(context, rootNavigator: useRootNavigator).push(route);
  });

  return controller;
}

/// Show a popover anchored to a source widget
///
/// A popover is a small modal that appears near a button or widget,
/// with an arrow pointing to the source. It automatically positions
/// itself above or below the source based on available space.
///
/// Returns a [SBottomSheetController] that can be used to register
/// callbacks for when the popover is dismissed.
///
/// Example:
/// ```dart
/// showSPopover(
///   context: context,
///   child: PopoverContent(),
/// ).whenComplete(() {
///   print('Popover dismissed');
/// });
/// ```
SBottomSheetController showSPopover({
  required BuildContext context,
  required Widget child,
  Color? backgroundColor,
  Color? barrierColor,
  double? width,
  double? borderRadius,
  bool useRootNavigator = false,
  Offset? position,
}) {
  return _showSModalBottomSheetInternal(
    context: context,
    child: child,
    backgroundColor: backgroundColor ?? Colors.white.withAlpha(200), // Glass type effect
    barrierColor: barrierColor,
    enableDrag: false,
    useRootNavigator: useRootNavigator,
    enablePopoverEffect: true,
    width: width,
    borderRadius: borderRadius,
    popoverPosition: position,
  );
}

/// Show a bottom sheet
///
/// A bottom sheet slides up from the bottom of the screen on mobile devices,
/// or appears as a centered dialog on tablets. It can be dragged to dismiss.
///
/// Returns a [SBottomSheetController] that can be used to register
/// callbacks for when the sheet is dismissed.
///
/// Example:
/// ```dart
/// showSModalBottomSheet(
///   context: context,
///   child: SheetContent(),
/// ).whenComplete(() {
///   print('Sheet dismissed');
/// });
/// ```
SBottomSheetController showSModalBottomSheet({
  required BuildContext context,
  required Widget child,
  Color? backgroundColor,
  Color? barrierColor,
  bool enableDrag = true,
  double? width,
  double? borderRadius,
  bool useRootNavigator = false,
}) {
  return _showSModalBottomSheetInternal(
    context: context,
    child: child,
    backgroundColor: backgroundColor ?? Colors.white.withAlpha(200), // Glass type effect
    barrierColor: barrierColor,
    enableDrag: enableDrag,
    useRootNavigator: useRootNavigator,
    width: width,
    borderRadius: borderRadius,
    enablePopoverEffect: false,
  );
}

/// Show a menu popover with a list of menu items
///
/// A menu is a popover that displays a list of selectable options.
/// It appears near the source widget and automatically positions itself.
///
/// Returns a [SBottomSheetController] that can be used to register
/// callbacks for when the menu is dismissed.
///
/// Example:
/// ```dart
/// showSMenu(
///   context: context,
///   items: [
///     SPopupMenuItem(
///       title: 'Edit',
///       icon: Icons.edit,
///       onTap: () => print('Edit tapped'),
///     ),
///     SPopupMenuItem(
///       title: 'Delete',
///       icon: Icons.delete,
///       destructive: true,
///       onTap: () => print('Delete tapped'),
///     ),
///   ],
/// );
/// ```
SBottomSheetController showSMenu({
  required BuildContext context,
  required List<SPopupMenuItem> items,
  Color? backgroundColor,
  Color? barrierColor,
  double? width,
  bool useRootNavigator = false,
  Offset? position,
}) {
  return showSPopover(
    context: context,
    backgroundColor: backgroundColor ?? Colors.white.withAlpha(200),
    barrierColor: barrierColor,
    width: width ?? 238,
    borderRadius: 20,
    useRootNavigator: useRootNavigator,
    position: position,
    child: SizedBox(
      width: double.maxFinite,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: SPopupMenuItemGroup(items: items),
      ),
    ),
  );
}
