import 'package:lab_01/models/smart_device.dart';
import 'package:material_ui/material_ui.dart';

/// Mock data for the dashboard (no real devices are connected).
const List<SmartDevice> mockDevices = <SmartDevice>[
  SmartDevice(
    name: 'Годівниця',
    room: 'Кухня',
    icon: Icons.restaurant,
    reading: 'Порція о 18:00',
  ),
  SmartDevice(
    name: 'Поїлка',
    room: 'Кухня',
    icon: Icons.water_drop_outlined,
    reading: '280 мл',
  ),
  SmartDevice(
    name: 'Контейнер із кормом',
    room: 'Кухня',
    icon: Icons.inventory_2_outlined,
    reading: 'Залишилось 1,2 кг',
  ),
  SmartDevice(
    name: 'Камера біля миски',
    room: 'Кухня',
    icon: Icons.videocam_outlined,
    reading: 'Онлайн',
  ),
];
