/// Low-level exceptions thrown by the **data layer** (datasources / services).
///
/// These carry technical detail. The repository layer catches them and converts
/// them into user-facing [Failure]s (see `failure_mapper.dart`), so the
/// presentation layer never deals with raw exceptions.
sealed class AppException implements Exception {
  const AppException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => '$runtimeType: $message';
}

/// A backend/server error (e.g. Firestore unavailable, permission denied).
class ServerException extends AppException {
  const ServerException(super.message, {super.cause});
}

/// No network connectivity.
class NetworkException extends AppException {
  const NetworkException([super.message = 'No internet connection']);
}

/// Local storage / cache error.
class CacheException extends AppException {
  const CacheException(super.message, {super.cause});
}

/// Authentication error. [code] preserves the provider's error code
/// (e.g. FirebaseAuth codes like 'wrong-password') for precise mapping.
class AuthException extends AppException {
  const AuthException(super.message, {this.code, super.cause});
  final String? code;
}

/// Any unexpected/unclassified error.
class UnknownException extends AppException {
  const UnknownException([super.message = 'An unexpected error occurred']);
}
