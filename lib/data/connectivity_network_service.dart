import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:lab_01/domain/services/network_service.dart';

/// Reads the network state with the connectivity_plus plugin.
class ConnectivityNetworkService implements INetworkService {
  /// Creates the service.
  const ConnectivityNetworkService(this._connectivity);

  final Connectivity _connectivity;

  @override
  Future<bool> isOnline() async {
    final List<ConnectivityResult> results = await _connectivity
        .checkConnectivity();
    return _hasConnection(results);
  }

  @override
  Stream<bool> get onStatusChanged =>
      _connectivity.onConnectivityChanged.map(_hasConnection).distinct();

  static bool _hasConnection(List<ConnectivityResult> results) {
    return results.any((ConnectivityResult item) {
      return item != ConnectivityResult.none;
    });
  }
}
