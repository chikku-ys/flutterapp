import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutterapp/core/routing/route_names.dart';
import 'package:flutterapp/features/auth/domain/entities/app_user.dart';
import 'package:flutterapp/features/auth/presentation/controllers/auth_providers.dart';
import 'package:flutterapp/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:flutterapp/features/auth/presentation/screens/login_screen.dart';
import 'package:flutterapp/features/auth/presentation/screens/register_screen.dart';
import 'package:flutterapp/features/auth/presentation/screens/splash_screen.dart';
import 'package:flutterapp/features/auth/presentation/screens/verify_email_screen.dart';
import 'package:flutterapp/features/home/presentation/screens/home_screen.dart';
import 'package:flutterapp/features/settings/presentation/screens/settings_screen.dart';
import 'package:go_router/go_router.dart';

/// The app router with an auth-aware `redirect` guard.
///
/// It bridges Riverpod's auth stream into go_router via a [ValueNotifier] used as
/// `refreshListenable`, so navigation reacts automatically to login/logout and
/// email-verification changes.
final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<AsyncValue<AppUser?>>(const AsyncLoading());
  ref.onDispose(refresh.dispose);
  ref.listen(
    authStateChangesProvider,
    (_, next) => refresh.value = next,
    fireImmediately: true,
  );

  return GoRouter(
    initialLocation: RoutePaths.splash,
    refreshListenable: refresh,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final auth = refresh.value;
      final loc = state.matchedLocation;

      // Auth state not determined yet -> stay on splash.
      if (!auth.hasValue && !auth.hasError) {
        return loc == RoutePaths.splash ? null : RoutePaths.splash;
      }

      final user = auth.asData?.value;
      final loggedIn = user != null;
      final onAuthPage = loc == RoutePaths.login ||
          loc == RoutePaths.register ||
          loc == RoutePaths.forgotPassword;

      if (!loggedIn) {
        return onAuthPage ? null : RoutePaths.login;
      }
      // Logged in but email not verified -> gate on the verify screen.
      if (!user.isEmailVerified) {
        return loc == RoutePaths.verifyEmail ? null : RoutePaths.verifyEmail;
      }
      // Fully authenticated -> keep away from splash/auth/verify screens.
      if (loc == RoutePaths.splash ||
          onAuthPage ||
          loc == RoutePaths.verifyEmail) {
        return RoutePaths.home;
      }
      return null;
    },
    routes: <RouteBase>[
      GoRoute(
        path: RoutePaths.splash,
        name: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RoutePaths.login,
        name: RouteNames.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.register,
        name: RouteNames.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: RoutePaths.forgotPassword,
        name: RouteNames.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: RoutePaths.verifyEmail,
        name: RouteNames.verifyEmail,
        builder: (context, state) => const VerifyEmailScreen(),
      ),
      GoRoute(
        path: RoutePaths.home,
        name: RouteNames.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: RoutePaths.settings,
        name: RouteNames.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Not found')),
      body: Center(child: Text('Route not found:\n${state.uri}')),
    ),
  );
});
