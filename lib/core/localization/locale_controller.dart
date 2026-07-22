import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutterapp/core/services/preferences_service.dart';

/// Controls the app's active [Locale] and persists it.
///
/// A `null` state means "follow the device locale". Watched by `MaterialApp`
/// so switching language rebuilds the whole app instantly (Milestone 6).
final localeControllerProvider =
    NotifierProvider<LocaleController, Locale?>(LocaleController.new);

class LocaleController extends Notifier<Locale?> {
  @override
  Locale? build() => ref.watch(preferencesServiceProvider).getLocale();

  /// Sets and persists the locale. Pass `null` to follow the system locale.
  Future<void> setLocale(Locale? locale) async {
    state = locale;
    await ref.read(preferencesServiceProvider).setLocale(locale);
  }
}
