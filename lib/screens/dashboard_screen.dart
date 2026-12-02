import 'package:lab_01/app_routes.dart';
import 'package:lab_01/data/mock_devices.dart';
import 'package:lab_01/models/smart_device.dart';
import 'package:lab_01/theme/app_theme.dart';
import 'package:lab_01/widgets/device_card.dart';
import 'package:lab_01/widgets/responsive_body.dart';
import 'package:lab_01/widgets/responsive_wrap.dart';
import 'package:lab_01/widgets/section_title.dart';
import 'package:lab_01/widgets/stat_tile.dart';
import 'package:material_ui/material_ui.dart';

/// Main screen: readings and the list of devices.
class DashboardScreen extends StatelessWidget {
  /// Creates the screen.
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Мій котик'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.person_outline),
            tooltip: 'Профіль',
            onPressed: () =>
                Navigator.pushNamed<void>(context, AppRoutes.profile),
          ),
        ],
      ),
      body: ResponsiveBody(
        maxWidth: 1000,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.medium,
            children: <Widget>[
              const SectionTitle('Сьогодні'),
              const ResponsiveWrap(
                minItemWidth: 200,
                children: <Widget>[
                  StatTile(
                    icon: Icons.restaurant,
                    label: 'Корм у мисці',
                    value: '45 г',
                  ),
                  StatTile(
                    icon: Icons.water_drop_outlined,
                    label: 'Вода',
                    value: '280 мл',
                  ),
                  StatTile(
                    icon: Icons.schedule,
                    label: 'Годувань сьогодні',
                    value: '3 з 4',
                  ),
                ],
              ),
              const SectionTitle('Пристрої'),
              ResponsiveWrap(
                children: <Widget>[
                  for (final SmartDevice device in mockDevices)
                    DeviceCard(device: device),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
