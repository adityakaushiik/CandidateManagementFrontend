import 'package:flutter/material.dart';

/// A reusable, headerless, clean page scaffold.
///
/// Use [variant] to switch minimal behaviors/styles without duplicating code.
class CleanPage extends StatelessWidget {
  const CleanPage({
    super.key,
    this.variant,
    this.child,
    this.backgroundColor,
    this.padding,
  });

  /// Optional variant key to tweak the look/behavior with shared code.
  final String? variant;

  /// Optional widget to render as the page body; if null, a minimal body
  /// is inferred from [variant].
  final Widget? child;

  /// Optional background color; defaults to theme canvas color.
  final Color? backgroundColor;

  /// Optional padding for the body content.
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final Widget body = child ?? _buildVariantBody(context, variant);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: padding != null ? Padding(padding: padding!, child: body) : body,
      ),
    );
  }

  Widget _buildVariantBody(BuildContext context, String? variant) {
    switch (variant) {
      case 'wa':
        // A completely clean/blank page for the '/wa' route.
        return const SizedBox.shrink();
      default:
        // Default minimal placeholder; intentionally empty to keep it clean.
        return const SizedBox.shrink();
    }
  }
}
