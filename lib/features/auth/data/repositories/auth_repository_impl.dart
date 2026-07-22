import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutterapp/core/constants/app_constants.dart';
import 'package:flutterapp/core/error/exceptions.dart';
import 'package:flutterapp/core/error/failure_mapper.dart';
import 'package:flutterapp/features/auth/data/models/user_model.dart';
import 'package:flutterapp/features/auth/domain/entities/app_user.dart';
import 'package:flutterapp/features/auth/domain/repositories/auth_repository.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Firebase-backed implementation of [AuthRepository].
///
/// Wraps FirebaseAuth + Google Sign-In, maps FirebaseAuth `User` -> [AppUser],
/// and keeps a mirror profile document at `users/{uid}` in Firestore. All errors
/// are converted to `Failure` via [mapErrorToFailure] so callers get clean types.
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  bool _googleInitialized = false;

  @override
  Stream<AppUser?> authStateChanges() => _auth.authStateChanges().map(
        (user) =>
            user == null ? null : UserModel.fromFirebaseUser(user).toEntity(),
      );

  @override
  AppUser? get currentUser {
    final user = _auth.currentUser;
    return user == null ? null : UserModel.fromFirebaseUser(user).toEntity();
  }

  @override
  Future<AppUser> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return UserModel.fromFirebaseUser(cred.user!).toEntity();
    } catch (e) {
      throw mapErrorToFailure(e);
    }
  }

  @override
  Future<AppUser> registerWithEmail({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = cred.user!;
      if (displayName != null && displayName.trim().isNotEmpty) {
        await user.updateDisplayName(displayName.trim());
      }
      await user.sendEmailVerification();
      await _upsertUserDoc(
        UserModel.fromFirebaseUser(user)
            .copyWith(displayName: displayName?.trim(), createdAt: DateTime.now()),
      );
      await user.reload();
      return UserModel.fromFirebaseUser(_auth.currentUser!).toEntity();
    } catch (e) {
      throw mapErrorToFailure(e);
    }
  }

  @override
  Future<AppUser> signInWithGoogle() async {
    try {
      final google = GoogleSignIn.instance;
      // google_sign_in 7.x uses an interactive `authenticate()` on mobile/desktop.
      if (!google.supportsAuthenticate()) {
        throw const AuthException(
          'Google sign-in via this method is not supported on this platform.',
          code: 'google-unsupported',
        );
      }
      if (!_googleInitialized) {
        await google.initialize();
        _googleInitialized = true;
      }
      final account = await google.authenticate();
      final idToken = account.authentication.idToken;
      final credential = GoogleAuthProvider.credential(idToken: idToken);
      final cred = await _auth.signInWithCredential(credential);
      final user = cred.user!;
      if (cred.additionalUserInfo?.isNewUser ?? false) {
        await _upsertUserDoc(
          UserModel.fromFirebaseUser(user).copyWith(createdAt: DateTime.now()),
        );
      }
      return UserModel.fromFirebaseUser(user).toEntity();
    } catch (e) {
      throw mapErrorToFailure(e);
    }
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } catch (e) {
      throw mapErrorToFailure(e);
    }
  }

  @override
  Future<void> sendEmailVerification() async {
    try {
      await _auth.currentUser?.sendEmailVerification();
    } catch (e) {
      throw mapErrorToFailure(e);
    }
  }

  @override
  Future<AppUser?> reloadUser() async {
    try {
      await _auth.currentUser?.reload();
      final user = _auth.currentUser;
      return user == null ? null : UserModel.fromFirebaseUser(user).toEntity();
    } catch (e) {
      throw mapErrorToFailure(e);
    }
  }

  @override
  Future<void> signOut() async {
    // Sign out of Firebase FIRST — this emits the auth-state change that drives
    // the redirect to the login screen. Must happen before anything that could
    // throw or hang (e.g. Google sign-out on web when never initialized).
    await _auth.signOut();
    // Best-effort Google sign-out, only if Google sign-in was actually used.
    if (_googleInitialized) {
      try {
        await GoogleSignIn.instance.signOut();
      } catch (_) {}
    }
  }

  Future<void> _upsertUserDoc(UserModel model) async {
    await _firestore
        .collection(AppConstants.usersCollection)
        .doc(model.id)
        .set(model.toFirestore(), SetOptions(merge: true));
  }
}
