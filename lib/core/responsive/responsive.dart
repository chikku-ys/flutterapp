import 'package:flutter/widgets.dart';
import 'package:flutterapp/core/responsive/breakpoints.dart';

/// Picks a different widget per size class using [LayoutBuilder] (so it responds
/// to the *available space*, not just the screen — works inside split views too).
///
/// Only [phone] is required; larger classes fall back to the next smaller one.
class Responsive extends StatelessWidget {
  const Responsive({
    super.key,
    required this.phone,
    this.tablet,
    this.desktop,
  });

  final Widget phone;
  final Widget? tablet;
  final Widget? desktop;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        if (width >= Breakpoints.desktop) return desktop ?? tablet ?? phone;
        if (width >= Breakpoints.tablet) return tablet ?? phone;
        return phone;
      },
    );
  }
}

/// Returns a value chosen by width — great for adaptive numbers like column
/// counts, padding, or font sizes. Example:
/// `final cols = responsiveValue(width, phone: 1, tablet: 2, desktop: 4);`
T responsiveValue<T>(
  double width, {
  required T phone,
  T? tablet,
  T? desktop,
}) {
  if (width >= Breakpoints.desktop && desktop != null) return desktop;
  if (width >= Breakpoints.tablet && tablet != null) return tablet;
  return phone;
}
