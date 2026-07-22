/// User-facing failures produced by the **repository/domain layer**.
///
/// Unlike [AppException]s (technical), a [Failure] carries a message safe to
/// show the user. Presentation code pattern-matches on the subtype to decide how
/// to react (e.g. show a "retry" button for [NetworkFailure]).
sealed class Failure implements Exception {
  const Failure(this.message);
  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Server error, please try again']);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No internet connection']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Local storage error']);
}

class AuthFailure extends Failure {
  const AuthFailure(super.message, {this.code});
  final String? code;
}

class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Something went wrong']);
}
