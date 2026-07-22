import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutterapp/core/error/exceptions.dart';
import 'package:flutterapp/core/error/failure.dart';

/// Converts a caught error into a user-facing [Failure]. Repositories call this
/// so the presentation layer only ever deals with clean [Failure] types.
Failure mapErrorToFailure(Object error) {
  // FirebaseAuthException is a subtype of FirebaseException — check it first.
  if (error is FirebaseAuthException) {
    return AuthFailure(_authMessage(error), code: error.code);
  }
  if (error is FirebaseException) {
    // Firestore / Storage / other Firebase services.
    return ServerFailure(error.message ?? 'Firebase error (${error.code}).');
  }
  return switch (error) {
    NetworkException e => NetworkFailure(e.message),
    AuthException e => AuthFailure(e.message, code: e.code),
    ServerException e => ServerFailure(e.message),
    CacheException e => CacheFailure(e.message),
    AppException e => UnknownFailure(e.message),
    _ => const UnknownFailure(),
  };
}

/// Maps FirebaseAuth error codes to friendly, user-safe messages.
String _authMessage(FirebaseAuthException e) {
  return switch (e.code) {
    'invalid-email' => 'That email address is invalid.',
    'user-disabled' => 'This account has been disabled.',
    'user-not-found' ||
    'wrong-password' ||
    'invalid-credential' =>
      'Incorrect email or password.',
    'email-already-in-use' => 'An account already exists for that email.',
    'weak-password' => 'Please choose a stronger password (min 8 characters).',
    'operation-not-allowed' => 'This sign-in method is not enabled.',
    'too-many-requests' => 'Too many attempts. Please try again later.',
    'account-exists-with-different-credential' =>
      'An account already exists with a different sign-in method.',
    'network-request-failed' => 'Network error. Check your connection.',
    _ => e.message ?? 'Authentication failed.',
  };
}
