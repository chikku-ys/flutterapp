import 'package:flutter/material.dart';

/// Typography helpers. We build on the Material 3 default [TextTheme] so text
/// scales correctly with the user's system font-size setting (accessibility),
/// and only tweak weights/spacing for a consistent brand feel.
///
/// To use a custom font later, add it to `pubspec.yaml` under `fonts:` and pass
/// `fontFamily` here.
class AppTypography {
  const AppTypography._();

  static const String? fontFamily = null; // e.g. 'Inter' once a font is added.

  static TextTheme build(TextTheme base) {
    return base
        .apply(fontFamily: fontFamily)
        .copyWith(
          titleLarge: base.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          titleMedium: base.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          labelLarge: base.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        );
  }
}
