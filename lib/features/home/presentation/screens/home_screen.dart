import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutterapp/core/extensions/context_extensions.dart';
import 'package:flutterapp/core/routing/route_names.dart';
import 'package:flutterapp/features/auth/presentation/controllers/auth_providers.dart';
import 'package:go_router/go_router.dart';

/// Home screen for authenticated users. Shows their profile summary and gives
/// access to settings + logout. A full feature slice lands in Milestone 7.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.home),
        actions: [
          IconButton(
            tooltip: l10n.settings,
            onPressed: () => context.pushNamed(RouteNames.settings),
            icon: const Icon(Icons.settings_outlined),
          ),
          IconButton(
            tooltip: l10n.logOut,
            onPressed: () =>
                ref.read(authControllerProvider.notifier).signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: (user?.photoUrl != null)
                        ? NetworkImage(user!.photoUrl!)
                        : null,
                    child: (user?.photoUrl == null)
                        ? const Icon(Icons.person, size: 40)
                        : null,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    (user?.displayName?.isNotEmpty ?? false)
                        ? user!.displayName!
                        : l10n.welcomeMessage,
                    textAlign: TextAlign.center,
                    style: context.textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  if (user != null)
                    Text(
                      l10n.signedInAs(user.email),
                      textAlign: TextAlign.center,
                      style: context.textTheme.bodyMedium
                          ?.copyWith(color: context.colors.onSurfaceVariant),
                    ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.deviceLabel(context.deviceType.name),
                    style: context.textTheme.bodySmall
                        ?.copyWith(color: context.colors.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
