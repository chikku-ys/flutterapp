/// Centralized route paths and names.
///
/// Using constants (never string literals scattered in code) prevents typos and
/// makes refactors safe. `path` is the URL; `name` is used for `goNamed`.
class RoutePaths {
  const RoutePaths._();

  static const String splash = '/splash';
  static const String home = '/';
  static const String settings = '/settings';

  // Auth routes are added in Milestone 4:
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String verifyEmail = '/verify-email';
}

class RouteNames {
  const RouteNames._();

  static const String splash = 'splash';
  static const String home = 'home';
  static const String settings = 'settings';
  static const String login = 'login';
  static const String register = 'register';
  static const String forgotPassword = 'forgotPassword';
  static const String verifyEmail = 'verifyEmail';
}
