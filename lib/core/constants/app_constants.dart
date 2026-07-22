/// App-wide constant values that never change at runtime.
///
/// Keep only truly global, environment-agnostic constants here. Feature-specific
/// constants belong inside the relevant feature folder.
class AppConstants {
  const AppConstants._();

  /// Human-readable application name (used in UI where a non-localized name is fine).
  static const String appName = 'FlutterApp';

  /// Default animation / transition durations.
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 350);
  static const Duration splashDuration = Duration(milliseconds: 800);

  /// Default snackbar display duration.
  static const Duration snackBarDuration = Duration(seconds: 3);

  /// Firestore collection names (used from Milestone 3 onward).
  static const String usersCollection = 'users';
}
