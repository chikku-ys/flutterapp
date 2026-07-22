// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'FlutterApp';

  @override
  String get home => 'Home';

  @override
  String get settings => 'Settings';

  @override
  String get welcomeMessage => 'Welcome to your enterprise Flutter app';

  @override
  String deviceLabel(String device) {
    return 'Current layout: $device';
  }

  @override
  String get goToSettings => 'Open settings';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get systemDefault => 'System default';

  @override
  String get retry => 'Retry';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get noInternet => 'No internet connection';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle => 'Sign in to continue';

  @override
  String get registerTitle => 'Create your account';

  @override
  String get registerSubtitle => 'Sign up to get started';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get fullName => 'Full name';

  @override
  String get signIn => 'Sign in';

  @override
  String get signUp => 'Sign up';

  @override
  String get logIn => 'Log in';

  @override
  String get logOut => 'Log out';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get orDivider => 'OR';

  @override
  String get forgotPasswordQ => 'Forgot password?';

  @override
  String get forgotPasswordTitle => 'Reset your password';

  @override
  String get forgotPasswordSubtitle =>
      'Enter your email and we\'ll send you a reset link.';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String resetLinkSent(String email) {
    return 'If an account exists for $email, a reset link has been sent.';
  }

  @override
  String get noAccountRegister => 'Don\'t have an account? Sign up';

  @override
  String get haveAccountLogin => 'Already have an account? Sign in';

  @override
  String get verifyEmailTitle => 'Verify your email';

  @override
  String verifyEmailBody(String email) {
    return 'We sent a verification link to $email. Open it, then tap Continue.';
  }

  @override
  String get resendVerification => 'Resend email';

  @override
  String get iHaveVerified => 'I\'ve verified — continue';

  @override
  String get verificationResent => 'Verification email sent';

  @override
  String get notVerifiedYet =>
      'Email not verified yet. Please check your inbox.';

  @override
  String signedInAs(String email) {
    return 'Signed in as $email';
  }
}
