import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutterapp/core/error/failure.dart';
import 'package:flutterapp/core/extensions/context_extensions.dart';
import 'package:flutterapp/core/utils/validators.dart';
import 'package:flutterapp/core/widgets/app_button.dart';
import 'package:flutterapp/core/widgets/app_text_field.dart';
import 'package:flutterapp/features/auth/presentation/controllers/auth_providers.dart';
import 'package:go_router/go_router.dart';

/// Registration. On success FirebaseAuth signs the user in (unverified), so the
/// router redirect sends them to the verify-email screen automatically.
class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    await ref.read(authControllerProvider.notifier).register(
          _email.text,
          _password.text,
          displayName: _name.text,
        );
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
      appBar: AppBar(title: Text(l10n.signUp)),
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
                    Text(l10n.registerTitle,
                        style: context.textTheme.headlineSmall),
                    const SizedBox(height: 4),
                    Text(l10n.registerSubtitle,
                        style: context.textTheme.bodyMedium
                            ?.copyWith(color: context.colors.onSurfaceVariant)),
                    const SizedBox(height: 24),
                    AppTextField(
                      controller: _name,
                      label: l10n.fullName,
                      textInputAction: TextInputAction.next,
                      prefixIcon: const Icon(Icons.person_outline),
                      validator: (v) =>
                          Validators.required(v, field: l10n.fullName),
                    ),
                    const SizedBox(height: 16),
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
                      textInputAction: TextInputAction.next,
                      prefixIcon: const Icon(Icons.lock_outline),
                      validator: (v) => Validators.password(v),
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _confirm,
                      label: l10n.confirmPassword,
                      obscureText: true,
                      textInputAction: TextInputAction.done,
                      prefixIcon: const Icon(Icons.lock_outline),
                      validator: (v) =>
                          Validators.confirmPassword(v, _password.text),
                      onFieldSubmitted: (_) => _submit(),
                    ),
                    const SizedBox(height: 24),
                    AppButton(
                        label: l10n.signUp,
                        isLoading: isBusy,
                        onPressed: _submit),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: () => context.pop(),
                      child: Text(l10n.haveAccountLogin),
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
