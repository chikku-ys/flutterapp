import 'package:flutter/material.dart';

/// Metadata for every language the app intends to support.
///
/// The **active** set is whatever `flutter gen-l10n` produced from the `.arb`
/// files (currently English only). As `.arb` files are added in Milestone 6,
/// `AppLocalizations.supportedLocales` grows automatically and the settings
/// language list (which filters this list against it) fills in — no code change.
class AppLocale {
  const AppLocale(this.locale, this.nativeName, this.englishName);

  final Locale locale;
  final String nativeName;
  final String englishName;
}

const List<AppLocale> supportedAppLocales = <AppLocale>[
  AppLocale(Locale('en'), 'English', 'English'),
  AppLocale(Locale('ml'), 'മലയാളം', 'Malayalam'),
  AppLocale(Locale('ta'), 'தமிழ்', 'Tamil'),
  AppLocale(Locale('hi'), 'हिन्दी', 'Hindi'),
  AppLocale(Locale('ar'), 'العربية', 'Arabic'),
];
