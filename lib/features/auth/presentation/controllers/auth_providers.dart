import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutterapp/core/services/firebase/firebase_providers.dart';
import 'package:flutterapp/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutterapp/features/auth/domain/entities/app_user.dart';
import 'package:flutterapp/features/auth/domain/repositories/auth_repository.dart';

/// DI: bind the [AuthRepository] interface to its Firebase implementation.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    ref.watch(firebaseAuthProvider),
    ref.watch(firebaseFirestoreProvider),
  );
});

/// The source of truth for "is the user logged in?" — drives router redirects.
final authStateChangesProvider = StreamProvider<AppUser?>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
});

/// The current user (or null), derived from the auth stream's latest value.
final currentUserProvider = Provider<AppUser?>((ref) {
  return ref.watch(authStateChangesProvider).asData?.value;
});

/// Controller for auth *actions*. Its [AsyncValue] exposes loading/error for the
/// UI (spinners, error snackbars). Success is observed via the auth stream, so
/// these methods return `void`.
final authControllerProvider =
    AsyncNotifierProvider<AuthController, void>(AuthController.new);

class AuthController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  AuthRepository get _repo => ref.read(authRepositoryProvider);

  Future<void> signInWithEmail(String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => _repo.signInWithEmail(email: email, password: password),
    );
  }

  Future<void> register(String email, String password, {String? displayName}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => _repo.registerWithEmail(
        email: email,
        password: password,
        displayName: displayName,
      ),
    );
  }

  Future<void> signInWithGoogle() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_repo.signInWithGoogle);
  }

  Future<void> sendPasswordReset(String email) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _repo.sendPasswordResetEmail(email));
  }

  Future<void> sendEmailVerification() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_repo.sendEmailVerification);
  }

  Future<void> signOut() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_repo.signOut);
  }
}
