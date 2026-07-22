import 'package:flutter/material.dart';

/// Central color palette. UI code should prefer `Theme.of(context).colorScheme`
/// (available via `context.colors`) so light/dark adapt automatically. These
/// seeds/semantic colors are used to *build* those schemes and for the few
/// brand colors that stay constant across themes.
class AppColors {
  const AppColors._();

  /// Primary brand seed — the ColorScheme is generated from this.
  static const Color primarySeed = Color(0xFF2563EB); // Blue 600
  static const Color secondarySeed = Color(0xFF7C3AED); // Violet 600

  /// Semantic colors (kept constant across themes).
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFF59E0B);
  static const Color danger = Color(0xFFDC2626);
  static const Color info = Color(0xFF0EA5E9);
}
