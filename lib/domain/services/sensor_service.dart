import 'package:lab_01/domain/entities/sensor_reading.dart';

/// State of the connection to the message broker.
enum SensorConnectionStatus {
  /// There is no connection.
  disconnected,

  /// The connection is being established.
  connecting,

  /// Connected and subscribed to the topic.
  connected,
}

/// Contract for the source of the sensor data (MQTT, REST, a fake...).
abstract interface class ISensorService {
  /// Messages received from the sensor.
  Stream<SensorReading> get readings;

  /// Changes of the connection state.
  Stream<SensorConnectionStatus> get statuses;

  /// Current state of the connection.
  SensorConnectionStatus get status;

  /// Connects to the broker and subscribes to the topic.
  Future<void> connect();

  /// Closes the connection.
  Future<void> disconnect();

  /// Closes the connection and all the streams of the service.
  Future<void> dispose();
}
