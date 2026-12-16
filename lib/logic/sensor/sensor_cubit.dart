import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab_01/domain/entities/sensor_reading.dart';
import 'package:lab_01/domain/services/sensor_monitor.dart';
import 'package:lab_01/domain/services/sensor_service.dart';
import 'package:lab_01/logic/sensor/sensor_state.dart';

class SensorCubit extends Cubit<SensorState> {
  SensorCubit(this._monitor) : super(SensorState(_monitor.status)) {
    _readings = _monitor.readings.listen(
      (SensorReading reading) => emit(SensorState(state.status, last: reading)),
    );
    _statuses = _monitor.statuses.listen(
      (SensorConnectionStatus status) =>
          emit(SensorState(status, last: state.last)),
    );
    unawaited(_monitor.start());
  }

  final SensorMonitor _monitor;
  late final StreamSubscription<SensorReading> _readings;
  late final StreamSubscription<SensorConnectionStatus> _statuses;

  @override
  Future<void> close() async {
    await _readings.cancel();
    await _statuses.cancel();
    await _monitor.stop();
    return super.close();
  }
}
