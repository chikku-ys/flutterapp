import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutterapp/core/services/preferences_service.dart';

/// Controls the app's [ThemeMode] (light / dark / system) and persists the
/// user's choice. This is the "ViewModel" for theming in our MVVM setup.
///
/// UI watches [themeModeControllerProvider]; changing it rebuilds `MaterialApp`.
final themeModeControllerProvider =
    NotifierProvider<ThemeModeController, ThemeMode>(ThemeModeController.new);

class ThemeModeController extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    // Initial value comes from persisted preferences (falls back to system).
    return ref.watch(preferencesServiceProvider).getThemeMode();
  }

  /// Sets and persists the theme mode.
  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await ref.read(preferencesServiceProvider).setThemeMode(mode);
  }

  /// Convenience toggle between light and dark (ignores system).
  Future<void> toggle() =>
      setThemeMode(state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
}
