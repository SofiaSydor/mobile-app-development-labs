import 'package:lab_01/domain/entities/sensor_reading.dart';
import 'package:lab_01/domain/services/sensor_service.dart';

final class SensorState {
  const SensorState(this.status, {this.last});
  final SensorConnectionStatus status;
  final SensorReading? last;
}
