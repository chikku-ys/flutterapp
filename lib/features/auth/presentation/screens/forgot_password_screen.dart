import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutterapp/core/error/failure.dart';
import 'package:flutterapp/core/extensions/context_extensions.dart';
import 'package:flutterapp/core/utils/validators.dart';
import 'package:flutterapp/core/widgets/app_button.dart';
import 'package:flutterapp/core/widgets/app_text_field.dart';
import 'package:flutterapp/features/auth/presentation/controllers/auth_providers.dart';
import 'package:go_router/go_router.dart';

/// Sends a Firebase password-reset email. Shows a neutral confirmation whether
/// or not the account exists (avoids leaking which emails are registered).
class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    final email = _email.text.trim();
    await ref.read(authControllerProvider.notifier).sendPasswordReset(email);
    if (!mounted) return;
    if (!ref.read(authControllerProvider).hasError) {
      context.showSnackBar(context.l10n.resetLinkSent(email));
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isBusy = ref.watch(authControllerProvider).isLoading;

    ref.listen(authControllerProvider, (prev, next) {
      if (next.hasError && !next.isLoading) {
        final err = next.error;
        context.showSnackBar(
          err is Failure ? err.message : l10n.somethingWentWrong,
        );
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text(l10n.forgotPasswordTitle)),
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
                    Text(l10n.forgotPasswordSubtitle,
                        style: context.textTheme.bodyMedium
                            ?.copyWith(color: context.colors.onSurfaceVariant)),
                    const SizedBox(height: 24),
                    AppTextField(
                      controller: _email,
                      label: l10n.email,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.done,
                      prefixIcon: const Icon(Icons.email_outlined),
                      validator: Validators.email,
                      onFieldSubmitted: (_) => _submit(),
                    ),
                    const SizedBox(height: 24),
                    AppButton(
                        label: l10n.sendResetLink,
                        isLoading: isBusy,
                        onPressed: _submit),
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
