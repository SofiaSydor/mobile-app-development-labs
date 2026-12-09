import 'dart:async';

import 'package:lab_01/core/theme/app_theme.dart';
import 'package:lab_01/domain/entities/sensor_reading.dart';
import 'package:lab_01/domain/services/sensor_monitor.dart';
import 'package:lab_01/domain/services/sensor_service.dart';
import 'package:material_ui/material_ui.dart';

/// Card with the last value received from the sensor through MQTT.
class SensorCard extends StatefulWidget {
  /// Creates the card.
  const SensorCard({required this.monitor, super.key});

  /// Source of the data, the card does not know the MQTT protocol.
  final SensorMonitor monitor;

  @override
  State<SensorCard> createState() => _SensorCardState();
}

class _SensorCardState extends State<SensorCard> {
  StreamSubscription<SensorReading>? _readingsSubscription;
  StreamSubscription<SensorConnectionStatus>? _statusSubscription;
  late SensorConnectionStatus _status = widget.monitor.status;
  SensorReading? _last;

  @override
  void initState() {
    super.initState();
    _readingsSubscription = widget.monitor.readings.listen(
      (SensorReading reading) => setState(() => _last = reading),
    );
    _statusSubscription = widget.monitor.statuses.listen(
      (SensorConnectionStatus status) => setState(() => _status = status),
    );
  }

  @override
  void dispose() {
    unawaited(_readingsSubscription?.cancel());
    unawaited(_statusSubscription?.cancel());
    super.dispose();
  }

  String get _statusText {
    return switch (_status) {
      SensorConnectionStatus.connected => 'Підключено',
      SensorConnectionStatus.connecting => 'Підключення…',
      SensorConnectionStatus.disconnected => 'Не підключено',
    };
  }

  String get _valueText {
    final SensorReading? last = _last;
    if (last == null) {
      return '—';
    }
    final double? temperature = last.temperature;
    return temperature == null
        ? last.payload
        : '${temperature.toStringAsFixed(1)} °C';
  }

  String get _timeText {
    final SensorReading? last = _last;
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
    final bool isConnected = _status == SensorConnectionStatus.connected;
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
                  Text(_valueText, style: theme.textTheme.headlineSmall),
                  Text(_timeText, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
            Column(
              children: <Widget>[
                Icon(
                  isConnected ? Icons.cloud_done : Icons.cloud_off,
                  color: isConnected ? Colors.green : theme.colorScheme.error,
                ),
                Text(_statusText, style: theme.textTheme.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
