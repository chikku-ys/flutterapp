import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutterapp/core/localization/generated/app_localizations.dart';
import 'package:flutterapp/core/localization/locale_controller.dart';
import 'package:flutterapp/core/routing/app_router.dart';
import 'package:flutterapp/core/theme/app_theme.dart';
import 'package:flutterapp/core/theme/theme_controller.dart';

/// The root widget. A [ConsumerWidget] so it rebuilds when the theme mode or
/// locale changes. Uses `MaterialApp.router` because routing is handled by
/// go_router. Localization + RTL are wired here (Flutter flips direction
/// automatically for RTL locales like Arabic).
class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final themeMode = ref.watch(themeModeControllerProvider);
    final locale = ref.watch(localeControllerProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: router,
    );
  }
}
