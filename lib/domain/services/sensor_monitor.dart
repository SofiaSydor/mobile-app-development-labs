import 'dart:async';

import 'package:lab_01/domain/entities/sensor_reading.dart';
import 'package:lab_01/domain/services/network_service.dart';
import 'package:lab_01/domain/services/sensor_service.dart';

/// Keeps the sensor connection in line with the network state.
///
/// It connects when the network is available and disconnects when it is
/// lost, so the widgets do not need to know anything about it.
class SensorMonitor {
  /// Creates the monitor.
  SensorMonitor({required this.network, required this.sensor});

  /// Source of the network state.
  final INetworkService network;

  /// Source of the sensor data.
  final ISensorService sensor;

  StreamSubscription<bool>? _networkSubscription;

  /// Messages received from the sensor.
  Stream<SensorReading> get readings => sensor.readings;

  /// Changes of the connection state.
  Stream<SensorConnectionStatus> get statuses => sensor.statuses;

  /// Current state of the connection.
  SensorConnectionStatus get status => sensor.status;

  /// Starts to follow the network and connects if it is available.
  Future<void> start() async {
    if (_networkSubscription != null) {
      return;
    }
    _networkSubscription = network.onStatusChanged.listen(_onNetworkChanged);
    if (await network.isOnline()) {
      await sensor.connect();
    }
  }

  /// Stops to follow the network and closes the connection.
  Future<void> stop() async {
    await _networkSubscription?.cancel();
    _networkSubscription = null;
    await sensor.disconnect();
  }

  /// Stops the monitor and releases the sensor service.
  Future<void> dispose() async {
    await stop();
    await sensor.dispose();
  }

  void _onNetworkChanged(bool isOnline) {
    unawaited(isOnline ? sensor.connect() : sensor.disconnect());
  }
}
