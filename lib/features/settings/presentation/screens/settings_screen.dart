import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutterapp/core/extensions/context_extensions.dart';
import 'package:flutterapp/core/localization/generated/app_localizations.dart';
import 'package:flutterapp/core/localization/locale_controller.dart';
import 'package:flutterapp/core/localization/supported_locales.dart';
import 'package:flutterapp/core/theme/theme_controller.dart';

/// Settings screen: change theme (light/dark/system) and language. Both persist
/// via Riverpod controllers + SharedPreferences.
///
/// Uses plain [ListTile]s with a check mark for selection (no deprecated Radio
/// APIs). The language list is driven by the *generated* supported locales, so
/// it automatically expands when we add translations in Milestone 6.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final themeMode = ref.watch(themeModeControllerProvider);
    final locale = ref.watch(localeControllerProvider);

    // Only offer languages we actually have translations for.
    final available = supportedAppLocales
        .where((a) => AppLocalizations.supportedLocales.contains(a.locale))
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: ListView(
        children: [
          _SectionHeader(l10n.theme),
          _SelectableTile(
            title: l10n.themeSystem,
            icon: Icons.brightness_auto_outlined,
            selected: themeMode == ThemeMode.system,
            onTap: () => ref
                .read(themeModeControllerProvider.notifier)
                .setThemeMode(ThemeMode.system),
          ),
          _SelectableTile(
            title: l10n.themeLight,
            icon: Icons.light_mode_outlined,
            selected: themeMode == ThemeMode.light,
            onTap: () => ref
                .read(themeModeControllerProvider.notifier)
                .setThemeMode(ThemeMode.light),
          ),
          _SelectableTile(
            title: l10n.themeDark,
            icon: Icons.dark_mode_outlined,
            selected: themeMode == ThemeMode.dark,
            onTap: () => ref
                .read(themeModeControllerProvider.notifier)
                .setThemeMode(ThemeMode.dark),
          ),
          const Divider(height: 32),
          _SectionHeader(l10n.language),
          _SelectableTile(
            title: l10n.systemDefault,
            icon: Icons.language_outlined,
            selected: locale == null,
            onTap: () =>
                ref.read(localeControllerProvider.notifier).setLocale(null),
          ),
          for (final lang in available)
            _SelectableTile(
              title: lang.nativeName,
              subtitle: lang.englishName,
              selected: locale == lang.locale,
              onTap: () => ref
                  .read(localeControllerProvider.notifier)
                  .setLocale(lang.locale),
            ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: context.textTheme.labelMedium?.copyWith(
          color: context.colors.primary,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

class _SelectableTile extends StatelessWidget {
  const _SelectableTile({
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.icon,
  });

  final String title;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: icon == null ? null : Icon(icon),
      title: Text(title),
      subtitle: subtitle == null ? null : Text(subtitle!),
      trailing: selected
          ? Icon(Icons.check_circle, color: context.colors.primary)
          : const Icon(Icons.circle_outlined),
      onTap: onTap,
    );
  }
}
