import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutterapp/core/constants/storage_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Holds the [SharedPreferences] instance.
///
/// SharedPreferences must be loaded asynchronously *before* the app runs, so we
/// expose it here as an un-initialized provider and override it with the real
/// instance in `bootstrap()`. This lets the rest of the app read it
/// synchronously (no `FutureProvider` gymnastics for a value we already have).
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in bootstrap()',
  ),
);

/// Typed wrapper around SharedPreferences. Keeps raw key handling in one place.
final preferencesServiceProvider = Provider<PreferencesService>(
  (ref) => PreferencesService(ref.watch(sharedPreferencesProvider)),
);

/// A thin, typed facade over [SharedPreferences] for the values the app persists.
class PreferencesService {
  const PreferencesService(this._prefs);

  final SharedPreferences _prefs;

  // ---- Theme ----
  ThemeMode getThemeMode() {
    switch (_prefs.getString(StorageKeys.themeMode)) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> setThemeMode(ThemeMode mode) =>
      _prefs.setString(StorageKeys.themeMode, mode.name);

  // ---- Locale ----
  /// Returns the saved locale, or `null` to follow the device locale.
  Locale? getLocale() {
    final code = _prefs.getString(StorageKeys.locale);
    if (code == null || code.isEmpty) return null;
    return Locale(code);
  }

  Future<void> setLocale(Locale? locale) async {
    if (locale == null) {
      await _prefs.remove(StorageKeys.locale);
    } else {
      await _prefs.setString(StorageKeys.locale, locale.languageCode);
    }
  }

  // ---- Onboarding ----
  bool get onboardingSeen => _prefs.getBool(StorageKeys.onboardingSeen) ?? false;
  Future<void> setOnboardingSeen(bool value) =>
      _prefs.setBool(StorageKeys.onboardingSeen, value);
}
