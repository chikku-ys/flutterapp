import 'package:flutterapp/features/auth/domain/entities/app_user.dart';

/// Authentication contract (domain layer).
///
/// The presentation layer depends on this abstraction; the data layer supplies
/// the Firebase-backed implementation. On failure, methods throw a `Failure`
/// (mapped from FirebaseAuthException), which controllers capture via AsyncValue.
abstract interface class AuthRepository {
  /// Emits the current user (or null), then every auth state change thereafter.
  /// This is what drives "logged in vs logged out" routing.
  Stream<AppUser?> authStateChanges();

  /// The currently signed-in user, or null.
  AppUser? get currentUser;

  Future<AppUser> signInWithEmail({
    required String email,
    required String password,
  });

  Future<AppUser> registerWithEmail({
    required String email,
    required String password,
    String? displayName,
  });

  Future<AppUser> signInWithGoogle();

  Future<void> sendPasswordResetEmail(String email);

  Future<void> sendEmailVerification();

  /// Reloads the user from the server (e.g. to refresh email-verified status).
  Future<AppUser?> reloadUser();

  Future<void> signOut();
}
