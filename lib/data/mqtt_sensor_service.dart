import 'dart:async';

import 'package:lab_01/domain/entities/sensor_reading.dart';
import 'package:lab_01/domain/services/sensor_service.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

/// Receives the sensor data from an MQTT broker.
class MqttSensorService implements ISensorService {
  /// Creates the service for one [host] and one [topic].
  MqttSensorService({required this.host, required this.topic, this.port = 1883})
    : _clientId = 'catfeeder_${DateTime.now().millisecondsSinceEpoch}';

  /// Address of the broker.
  final String host;

  /// Topic that is listened to.
  final String topic;

  /// Port of the broker.
  final int port;

  final String _clientId;
  final StreamController<SensorReading> _readings =
      StreamController<SensorReading>.broadcast();
  final StreamController<SensorConnectionStatus> _statuses =
      StreamController<SensorConnectionStatus>.broadcast();

  MqttServerClient? _client;
  StreamSubscription<List<MqttReceivedMessage<MqttMessage>>>? _updates;
  SensorConnectionStatus _status = SensorConnectionStatus.disconnected;

  @override
  Stream<SensorReading> get readings => _readings.stream;

  @override
  Stream<SensorConnectionStatus> get statuses => _statuses.stream;

  @override
  SensorConnectionStatus get status => _status;

  @override
  Future<void> connect() async {
    if (_status != SensorConnectionStatus.disconnected) {
      return;
    }
    _setStatus(SensorConnectionStatus.connecting);
    final MqttServerClient client = MqttServerClient(host, _clientId)
      ..port = port
      ..keepAlivePeriod = 20
      ..logging(on: false)
      ..onDisconnected = _onDisconnected
      ..connectionMessage = MqttConnectMessage()
          .withClientIdentifier(_clientId)
          .startClean()
          .withWillQos(MqttQos.atMostOnce);
    _client = client;
    try {
      await client.connect();
    } on Exception {
      client.disconnect();
      _dropIfCurrent(client);
      return;
    }
    if (!identical(_client, client)) {
      return;
    }
    if (client.connectionStatus?.state != MqttConnectionState.connected) {
      client.disconnect();
      _dropIfCurrent(client);
      return;
    }
    client.subscribe(topic, MqttQos.atMostOnce);
    _updates = client.updates?.listen(_onMessages);
    _setStatus(SensorConnectionStatus.connected);
  }

  @override
  Future<void> disconnect() async {
    final MqttServerClient? client = _client;
    _client = null;
    await _updates?.cancel();
    _updates = null;
    client?.disconnect();
    _setStatus(SensorConnectionStatus.disconnected);
  }

  @override
  Future<void> dispose() async {
    await disconnect();
    await _readings.close();
    await _statuses.close();
  }

  void _onMessages(List<MqttReceivedMessage<MqttMessage>> messages) {
    for (final MqttReceivedMessage<MqttMessage> message in messages) {
      final MqttMessage raw = message.payload;
      if (raw is! MqttPublishMessage || _readings.isClosed) {
        continue;
      }
      final String payload = MqttPublishPayload.bytesToStringAsString(
        raw.payload.message,
      );
      _readings.add(
        SensorReading(payload: payload, receivedAt: DateTime.now()),
      );
    }
  }

  void _onDisconnected() {
    if (_client == null) {
      return;
    }
    unawaited(disconnect());
  }

  void _dropIfCurrent(MqttServerClient client) {
    if (identical(_client, client)) {
      _client = null;
      _setStatus(SensorConnectionStatus.disconnected);
    }
  }

  void _setStatus(SensorConnectionStatus status) {
    if (_status == status) {
      return;
    }
    _status = status;
    if (!_statuses.isClosed) {
      _statuses.add(status);
    }
  }
}
