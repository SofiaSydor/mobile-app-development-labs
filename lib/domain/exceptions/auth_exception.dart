/// Error of an authorization operation, [message] is shown to the user.
class AuthException implements Exception {
  /// Creates the exception.
  const AuthException(this.message);

  /// Human-readable description of the error.
  final String message;
}
