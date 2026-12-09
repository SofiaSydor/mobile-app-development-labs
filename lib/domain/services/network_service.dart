/// Contract for the state of the network connection.
abstract interface class INetworkService {
  /// Returns true if the device has a network connection right now.
  Future<bool> isOnline();

  /// Emits true when the connection appears and false when it is lost.
  Stream<bool> get onStatusChanged;
}
