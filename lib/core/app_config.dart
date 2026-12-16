/// Addresses of the external services used by the application.
abstract final class AppConfig {
  /// Base address of the REST API (the project on mockapi.io).
  static const String apiBaseUrl =
      'https://6b21be8b41ba3cb43e8fed49.mockapi.io';

  /// Address of the MQTT broker.
  static const String mqttBroker = 'broker.hivemq.com';

  /// Topic with the temperature of the sensor.
  static const String mqttTopic = 'catfeeder/sofia/temperature';
}
