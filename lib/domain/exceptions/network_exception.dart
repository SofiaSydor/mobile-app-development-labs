/// Error of a network operation, [message] is shown to the user.
class NetworkException implements Exception {
  /// Creates the exception.
  const NetworkException(this.message, {this.statusCode});

  /// Human-readable description of the error.
  final String message;

  /// HTTP status of the answer, null if there was no answer.
  final int? statusCode;
}
