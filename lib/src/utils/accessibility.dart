import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';

/// Accessibility utilities for swift_liquid widgets
/// 
/// Provides helper methods to make widgets accessible for screen readers,
/// keyboard navigation, and other assistive technologies.
/// 
/// Example:
/// ```dart
/// SAccessibility.wrap(
///   label: 'Close button',
///   hint: 'Double tap to close',
///   button: true,
///   child: IconButton(...),
/// )
/// ```
class SAccessibility {
  SAccessibility._();

  /// Wrap a widget with semantic labels for accessibility
  /// 
  /// [label] - The semantic label (required for screen readers)
  /// [hint] - Additional hint text
  /// [value] - Current value (for sliders, progress, etc.)
  /// [enabled] - Whether the widget is enabled
  /// [button] - Whether this is a button
  /// [onTap] - Tap handler for accessibility
  /// [excludeSemantics] - Whether to exclude child semantics
  /// [container] - Whether this is a container
  /// [header] - Whether this is a header
  /// [image] - Whether this is an image
  /// [textField] - Whether this is a text field
  /// [link] - Whether this is a link
  /// [selected] - Whether this is selected
  /// [checked] - Whether this is checked
  /// [toggled] - Whether this is toggled
  /// [slider] - Whether this is a slider
  /// [keyboardKey] - Keyboard key for activation
  static Widget wrap({
    required Widget child,
    String? label,
    String? hint,
    String? value,
    bool? enabled,
    bool? button,
    VoidCallback? onTap,
    bool excludeSemantics = false,
    bool container = false,
    bool header = false,
    bool image = false,
    bool textField = false,
    bool link = false,
    bool? selected,
    bool? checked,
    bool? toggled,
    bool slider = false,
    LogicalKeyboardKey? keyboardKey,
    String? tooltip,
    SemanticsSortKey? sortKey,
  }) {
    return Semantics(
      label: label,
      hint: hint,
      value: value,
      enabled: enabled ?? true,
      button: button ?? false,
      container: container,
      header: header,
      image: image,
      textField: textField,
      link: link,
      selected: selected,
      checked: checked,
      toggled: toggled,
      slider: slider,
      excludeSemantics: excludeSemantics,
      tooltip: tooltip,
      sortKey: sortKey,
      onTap: onTap,
      onLongPress: keyboardKey != null
          ? () {
              // Simulate keyboard press for accessibility
              // This is a placeholder - actual implementation would need
              // a way to trigger keyboard events
            }
          : null,
      child: child,
    );
  }

  /// Wrap a button with proper accessibility
  /// 
  /// Automatically sets button semantics and handles enabled state.
  /// 
  /// Example:
  /// ```dart
  /// SAccessibility.button(
  ///   label: 'Save',
  ///   hint: 'Saves the current document',
  ///   onPressed: () => save(),
  ///   child: Icon(Icons.save),
  /// )
  /// ```
  static Widget button({
    required Widget child,
    required String label,
    String? hint,
    VoidCallback? onPressed,
    bool selected = false,
    String? tooltip,
  }) {
    return Semantics(
      label: label,
      hint: hint,
      button: true,
      enabled: onPressed != null,
      selected: selected,
      tooltip: tooltip,
      onTap: onPressed,
      child: child,
    );
  }

  /// Wrap a modal with proper accessibility
  /// 
  /// Sets modal semantics and handles dismissibility.
  /// Note: Modal semantics are typically handled by the route, but this
  /// provides additional accessibility information.
  /// 
  /// Example:
  /// ```dart
  /// SAccessibility.modal(
  ///   label: 'Settings dialog',
  ///   dismissible: true,
  ///   child: Dialog(...),
  /// )
  /// ```
  static Widget modal({
    required Widget child,
    required String label,
    bool dismissible = true,
    String? hint,
  }) {
    return Semantics(
      label: label,
      hint: hint ?? (dismissible ? 'Double tap outside to dismiss' : null),
      // Modal semantics are handled by the route, not the Semantics widget
      // We use container to group modal content
      container: true,
      child: child,
    );
  }

  /// Wrap a text field with proper accessibility
  /// 
  /// Provides proper semantics for text input fields.
  /// 
  /// Example:
  /// ```dart
  /// SAccessibility.textField(
  ///   label: 'Email address',
  ///   hint: 'Enter your email',
  ///   value: emailController.text,
  ///   child: TextField(...),
  /// )
  /// ```
  static Widget textField({
    required Widget child,
    required String label,
    String? hint,
    String? value,
    String? error,
    bool enabled = true,
  }) {
    return Semantics(
      label: label,
      hint: hint,
      value: value,
      textField: true,
      enabled: enabled,
      child: child,
    );
  }

  /// Wrap an image with proper accessibility
  /// 
  /// Provides alternative text for images.
  /// 
  /// Example:
  /// ```dart
  /// SAccessibility.image(
  ///   label: 'Company logo',
  ///   child: Image.asset('logo.png'),
  /// )
  /// ```
  static Widget image({
    required Widget child,
    required String label,
    String? hint,
  }) {
    return Semantics(
      label: label,
      hint: hint,
      image: true,
      child: child,
    );
  }

  /// Wrap a link with proper accessibility
  /// 
  /// Provides proper semantics for links.
  /// 
  /// Example:
  /// ```dart
  /// SAccessibility.link(
  ///   label: 'Learn more',
  ///   hint: 'Opens in browser',
  ///   onTap: () => launchUrl(...),
  ///   child: Text('Learn more'),
  /// )
  /// ```
  static Widget link({
    required Widget child,
    required String label,
    String? hint,
    VoidCallback? onTap,
  }) {
    return Semantics(
      label: label,
      hint: hint,
      link: true,
      enabled: onTap != null,
      onTap: onTap,
      child: child,
    );
  }

  /// Wrap a checkbox with proper accessibility
  /// 
  /// Provides proper semantics for checkboxes.
  /// 
  /// Example:
  /// ```dart
  /// SAccessibility.checkbox(
  ///   label: 'Accept terms',
  ///   checked: isAccepted,
  ///   onTap: () => setState(() => isAccepted = !isAccepted),
  ///   child: Checkbox(...),
  /// )
  /// ```
  static Widget checkbox({
    required Widget child,
    required String label,
    required bool checked,
    String? hint,
    VoidCallback? onTap,
  }) {
    return Semantics(
      label: label,
      hint: hint,
      checked: checked,
      enabled: onTap != null,
      onTap: onTap,
      child: child,
    );
  }

  /// Wrap a toggle/switch with proper accessibility
  /// 
  /// Provides proper semantics for switches and toggles.
  /// 
  /// Example:
  /// ```dart
  /// SAccessibility.toggle(
  ///   label: 'Enable notifications',
  ///   toggled: isEnabled,
  ///   onTap: () => setState(() => isEnabled = !isEnabled),
  ///   child: Switch(...),
  /// )
  /// ```
  static Widget toggle({
    required Widget child,
    required String label,
    required bool toggled,
    String? hint,
    VoidCallback? onTap,
  }) {
    return Semantics(
      label: label,
      hint: hint,
      toggled: toggled,
      enabled: onTap != null,
      onTap: onTap,
      child: child,
    );
  }

  /// Wrap a slider with proper accessibility
  /// 
  /// Provides proper semantics for sliders.
  /// 
  /// Example:
  /// ```dart
  /// SAccessibility.slider(
  ///   label: 'Volume',
  ///   value: '${volume.toInt()}%',
  ///   child: Slider(...),
  /// )
  /// ```
  static Widget slider({
    required Widget child,
    required String label,
    String? value,
    String? hint,
  }) {
    return Semantics(
      label: label,
      hint: hint,
      value: value,
      slider: true,
      child: child,
    );
  }

  /// Wrap a header with proper accessibility
  /// 
  /// Provides proper semantics for headers.
  /// 
  /// Example:
  /// ```dart
  /// SAccessibility.header(
  ///   label: 'Settings',
  ///   level: 1,
  ///   child: Text('Settings', style: Theme.of(context).textTheme.headlineLarge),
  /// )
  /// ```
  static Widget header({
    required Widget child,
    required String label,
    int level = 1,
    String? hint,
  }) {
    return Semantics(
      label: label,
      hint: hint,
      header: true,
      sortKey: OrdinalSortKey(level.toDouble()),
      child: child,
    );
  }

  /// Announce a message to screen readers
  /// 
  /// Use this to announce important state changes to screen readers.
  /// 
  /// Example:
  /// ```dart
  /// SAccessibility.announce(
  ///   context,
  ///   'Item saved successfully',
  /// )
  /// ```
  static void announce(
    BuildContext context,
    String message,
  ) {
    final view = View.of(context);
    SemanticsService.sendAnnouncement(
      view,
      message,
      TextDirection.ltr,
    );
  }

  /// Live region for dynamic content updates
  /// 
  /// Use this for content that changes frequently and should be announced.
  /// Note: Flutter doesn't have a direct liveRegion property, but we can
  /// use container with proper labeling to achieve similar behavior.
  /// 
  /// Example:
  /// ```dart
  /// SAccessibility.liveRegion(
  ///   label: 'Current time',
  ///   value: DateTime.now().toString(),
  ///   child: Text(DateTime.now().toString()),
  /// )
  /// ```
  static Widget liveRegion({
    required Widget child,
    String? label,
    String? value,
    bool polite = true,
  }) {
    return Semantics(
      label: label,
      value: value,
      // Use container to group live region content
      container: true,
      sortKey: OrdinalSortKey(polite ? 0.0 : 1.0),
      child: child,
    );
  }
}
