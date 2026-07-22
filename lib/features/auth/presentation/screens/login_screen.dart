import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutterapp/core/error/failure.dart';
import 'package:flutterapp/core/extensions/context_extensions.dart';
import 'package:flutterapp/core/routing/route_names.dart';
import 'package:flutterapp/core/utils/validators.dart';
import 'package:flutterapp/core/widgets/app_button.dart';
import 'package:flutterapp/core/widgets/app_text_field.dart';
import 'package:flutterapp/features/auth/presentation/controllers/auth_providers.dart';
import 'package:go_router/go_router.dart';

/// Email/password + Google login. On success the router redirect navigates
/// automatically (to home, or to verify-email if unverified).
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    await ref
        .read(authControllerProvider.notifier)
        .signInWithEmail(_email.text, _password.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = ref.watch(authControllerProvider);
    final isBusy = state.isLoading;

    ref.listen(authControllerProvider, (prev, next) {
      if (next.hasError && !next.isLoading) {
        final err = next.error;
        context.showSnackBar(
          err is Failure ? err.message : l10n.somethingWentWrong,
        );
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Icon(Icons.lock_outline,
                        size: 56, color: context.colors.primary),
                    const SizedBox(height: 16),
                    Text(l10n.loginTitle,
                        textAlign: TextAlign.center,
                        style: context.textTheme.headlineSmall),
                    const SizedBox(height: 4),
                    Text(l10n.loginSubtitle,
                        textAlign: TextAlign.center,
                        style: context.textTheme.bodyMedium
                            ?.copyWith(color: context.colors.onSurfaceVariant)),
                    const SizedBox(height: 28),
                    AppTextField(
                      controller: _email,
                      label: l10n.email,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      prefixIcon: const Icon(Icons.email_outlined),
                      validator: Validators.email,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _password,
                      label: l10n.password,
                      obscureText: true,
                      textInputAction: TextInputAction.done,
                      prefixIcon: const Icon(Icons.lock_outline),
                      validator: (v) => Validators.password(v),
                      onFieldSubmitted: (_) => _submit(),
                    ),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton(
                        onPressed: () =>
                            context.pushNamed(RouteNames.forgotPassword),
                        child: Text(l10n.forgotPasswordQ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    AppButton(
                        label: l10n.signIn,
                        isLoading: isBusy,
                        onPressed: _submit),
                    const SizedBox(height: 16),
                    Row(children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(l10n.orDivider,
                            style: context.textTheme.labelSmall),
                      ),
                      const Expanded(child: Divider()),
                    ]),
                    const SizedBox(height: 16),
                    AppButton(
                      label: l10n.continueWithGoogle,
                      icon: Icons.g_mobiledata,
                      variant: AppButtonVariant.outlined,
                      onPressed: isBusy
                          ? null
                          : () => ref
                              .read(authControllerProvider.notifier)
                              .signInWithGoogle(),
                    ),
                    const SizedBox(height: 24),
                    TextButton(
                      onPressed: () => context.pushNamed(RouteNames.register),
                      child: Text(l10n.noAccountRegister),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
