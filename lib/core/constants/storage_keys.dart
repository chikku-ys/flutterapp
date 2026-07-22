/// Keys used for local key-value persistence (SharedPreferences).
///
/// Centralizing keys prevents typos and accidental collisions.
class StorageKeys {
  const StorageKeys._();

  static const String themeMode = 'pref_theme_mode';
  static const String locale = 'pref_locale';
  static const String onboardingSeen = 'pref_onboarding_seen';
}
