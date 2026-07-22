import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_user.freezed.dart';

/// Domain entity for an authenticated user.
///
/// Pure Dart — deliberately free of Firebase/JSON concerns (those belong to the
/// data layer's `UserModel`). The rest of the app depends on this, not on
/// FirebaseAuth's `User`.
@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    required String id,
    required String email,
    String? displayName,
    String? photoUrl,
    @Default(false) bool isEmailVerified,
  }) = _AppUser;
}
