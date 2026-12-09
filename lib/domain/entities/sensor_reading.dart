/// One message received from the sensor through MQTT.
class SensorReading {
  /// Creates a reading.
  const SensorReading({required this.payload, required this.receivedAt});

  /// Raw text of the message.
  final String payload;

  /// Time when the message was received.
  final DateTime receivedAt;

  /// Temperature as a number, or null if the payload is not a number.
  double? get temperature {
    return double.tryParse(payload.trim().replaceAll(',', '.'));
  }
}
