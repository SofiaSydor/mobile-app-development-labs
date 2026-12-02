import 'package:material_ui/material_ui.dart';

/// Static (mock) description of one IoT device.
class SmartDevice {
  /// Creates a device description.
  const SmartDevice({
    required this.name,
    required this.room,
    required this.icon,
    required this.reading,
    this.isOn = true,
  });

  /// Device name.
  final String name;

  /// Room where the device is installed.
  final String room;

  /// Icon of the device.
  final IconData icon;

  /// Last reading or status, already formatted as text.
  final String reading;

  /// Initial state of the switch.
  final bool isOn;
}
