import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab_01/core/theme/app_theme.dart';
import 'package:lab_01/domain/entities/sensor_reading.dart';
import 'package:lab_01/domain/services/sensor_service.dart';
import 'package:lab_01/logic/sensor/sensor_cubit.dart';
import 'package:lab_01/logic/sensor/sensor_state.dart';
import 'package:material_ui/material_ui.dart';

/// Card with the last value received from the sensor through MQTT.
class SensorCard extends StatelessWidget {
  /// Creates the card.
  const SensorCard({super.key});

  String _statusText(SensorConnectionStatus status) {
    return switch (status) {
      SensorConnectionStatus.connected => 'Підключено',
      SensorConnectionStatus.connecting => 'Підключення…',
      SensorConnectionStatus.disconnected => 'Не підключено',
    };
  }

  String _valueText(SensorReading? last) {
    if (last == null) {
      return '—';
    }
    final double? temperature = last.temperature;
    return temperature == null
        ? last.payload
        : '${temperature.toStringAsFixed(1)} °C';
  }

  String _timeText(SensorReading? last) {
    if (last == null) {
      return 'Очікуємо дані…';
    }
    final DateTime time = last.receivedAt;
    String two(int value) => value.toString().padLeft(2, '0');
    return 'Оновлено ${two(time.hour)}:${two(time.minute)}:${two(time.second)}';
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final SensorState state = context.watch<SensorCubit>().state;
    final bool isConnected = state.status == SensorConnectionStatus.connected;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Row(
          spacing: AppSpacing.medium,
          children: <Widget>[
            Icon(Icons.thermostat, size: 32, color: theme.colorScheme.primary),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Text('Температура (MQTT)'),
                  Text(
                    _valueText(state.last),
                    style: theme.textTheme.headlineSmall,
                  ),
                  Text(_timeText(state.last), style: theme.textTheme.bodySmall),
                ],
              ),
            ),
            Column(
              children: <Widget>[
                Icon(
                  isConnected ? Icons.cloud_done : Icons.cloud_off,
                  color: isConnected ? Colors.green : theme.colorScheme.error,
                ),
                Text(
                  _statusText(state.status),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
