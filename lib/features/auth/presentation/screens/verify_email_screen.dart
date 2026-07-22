import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutterapp/core/extensions/context_extensions.dart';
import 'package:flutterapp/core/widgets/app_button.dart';
import 'package:flutterapp/features/auth/presentation/controllers/auth_providers.dart';

/// Gate shown to logged-in-but-unverified users. They can resend the
/// verification email or, after clicking the link, tap Continue to proceed.
class VerifyEmailScreen extends ConsumerWidget {
  const VerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final user = ref.watch(currentUserProvider);
    final isBusy = ref.watch(authControllerProvider).isLoading;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.verifyEmailTitle),
        actions: [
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
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(Icons.mark_email_unread_outlined,
                      size: 64, color: context.colors.primary),
                  const SizedBox(height: 20),
                  Text(
                    l10n.verifyEmailBody(user?.email ?? ''),
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 28),
                  AppButton(
                    label: l10n.iHaveVerified,
                    isLoading: isBusy,
                    onPressed: () async {
                      final refreshed =
                          await ref.read(authRepositoryProvider).reloadUser();
                      if (!context.mounted) return;
                      if (refreshed != null && refreshed.isEmailVerified) {
                        // Force the auth stream to re-read the now-verified user,
                        // which triggers the router redirect to home.
                        ref.invalidate(authStateChangesProvider);
                      } else {
                        context.showSnackBar(l10n.notVerifiedYet);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  AppButton(
                    label: l10n.resendVerification,
                    variant: AppButtonVariant.outlined,
                    onPressed: () async {
                      await ref
                          .read(authControllerProvider.notifier)
                          .sendEmailVerification();
                      if (context.mounted) {
                        context.showSnackBar(l10n.verificationResent);
                      }
                    },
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
