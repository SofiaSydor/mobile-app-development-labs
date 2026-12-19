/// Thrown when the flashlight cannot be used.
class FlashlightException implements Exception {
  /// Creates the exception.
  const FlashlightException(this.message);

  /// Reason that can be shown to the user.
  final String message;
}

/// Contract for the flashlight.
abstract interface class IFlashlightService {
  /// Switches the flashlight and returns true if it is on now.
  Future<bool> toggle();
}
