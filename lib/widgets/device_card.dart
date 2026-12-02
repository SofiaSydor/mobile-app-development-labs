import 'package:lab_01/models/smart_device.dart';
import 'package:material_ui/material_ui.dart';

/// Card of one device with a switch (the switch only changes the UI).
class DeviceCard extends StatefulWidget {
  /// Creates the card.
  const DeviceCard({required this.device, super.key});

  /// Device to show.
  final SmartDevice device;

  @override
  State<DeviceCard> createState() => _DeviceCardState();
}

class _DeviceCardState extends State<DeviceCard> {
  late bool _isOn = widget.device.isOn;

  @override
  Widget build(BuildContext context) {
    final SmartDevice device = widget.device;
    return Card(
      child: SwitchListTile(
        secondary: Icon(device.icon),
        title: Text(device.name),
        subtitle: Text('${device.room} · ${device.reading}'),
        value: _isOn,
        onChanged: (bool value) => setState(() => _isOn = value),
      ),
    );
  }
}
