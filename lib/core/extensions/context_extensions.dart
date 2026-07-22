import 'package:flutter/material.dart';
import 'package:flutterapp/core/localization/generated/app_localizations.dart';
import 'package:flutterapp/core/responsive/breakpoints.dart';

/// Shortcuts on [BuildContext] to cut boilerplate in widgets.
///
/// Instead of `Theme.of(context).colorScheme` you write `context.colors`;
/// instead of `AppLocalizations.of(context)` you write `context.l10n`.
extension BuildContextX on BuildContext {
  // Theme
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  // Localization
  AppLocalizations get l10n => AppLocalizations.of(this);

  // MediaQuery / sizing
  Size get screenSize => MediaQuery.sizeOf(this);
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;
  EdgeInsets get viewPadding => MediaQuery.viewPaddingOf(this);
  bool get isRtl => Directionality.of(this) == TextDirection.rtl;

  // Responsive size class
  DeviceType get deviceType => Breakpoints.deviceType(screenWidth);
  bool get isPhone => screenWidth < Breakpoints.tablet;
  bool get isTablet =>
      screenWidth >= Breakpoints.tablet && screenWidth < Breakpoints.desktop;
  bool get isDesktop => screenWidth >= Breakpoints.desktop;

  // Snackbar helper
  void showSnackBar(String message) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
